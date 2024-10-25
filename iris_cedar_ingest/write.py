"""Write pandas dataframes to Synapse via bcp utility"""

import logging
import re
import pandas as pd
from bcpandas import SqlCreds, to_sql
from iris_cedar_ingest.pyodbc_database import PyodbcDatabase
from iris_cedar_ingest.status import Status


logger = logging.getLogger("write")


def write(
    df: pd.DataFrame, synapse: PyodbcDatabase, db: dict, target: dict, status: Status
):
    """Replace target table with data in df

    The procedure for this write process is:

    Create a new table in the database: new_{target_table}
    Load the data to that table with BCP
    Create a new table new2_{target_table} with transformations applied
    Rename {target_table} to old_{target_table}
    Rename new2_{target_table} to {target_table}

    Args:
        df (pd.DataFrame): Data to write
        synapse (PyodbcDatabase): database connection object
        db (dict): target database info/credentials
        target (dict): target table info
        status (Status): status object to log details
    """
    target_table = f"[{target['target_schema']}].[{target['target_table']}]"
    new_target_table = f"[{target['target_schema']}].[new_{target['target_table']}]"
    new2_target_table = f"[{target['target_schema']}].[new2_{target['target_table']}]"
    old_target_table = f"[{target['target_schema']}].[old_{target['target_table']}]"

    logger.info(f"Creating/replacing {new_target_table}")
    # If there is already a table called new_{target_table}, drop it
    synapse.execute(
        f"""
        IF OBJECT_ID (N'{new_target_table}', N'U') IS NOT NULL  
        DROP TABLE {new_target_table}; 
        """
    )
    # Create new_{target_table} with same structure as {target_table} and 0 rows
    synapse.execute(
        f"""
        CREATE TABLE {new_target_table} WITH
        (
            DISTRIBUTION = ROUND_ROBIN
            ,CLUSTERED COLUMNSTORE INDEX
        )
        AS SELECT * FROM {target_table} WHERE 1!=1
        """
    )

    # Load data to new table with bcp
    logger.info(f"Begin loading data to {new_target_table} with bcp")
    # Replace LF characters with CR in text fields
    # This resolves an issue where quotation characters are left in the data by
    # removing the need to quote text fields.
    # The LF characters will be replaced back in the destination table after the import.
    df[df.select_dtypes("object").columns] = df[df.select_dtypes("object").columns].map(
        lambda x: re.sub("\r\n", "\n", x) if isinstance(x,str) else x, na_action="ignore"
    )
    df[df.select_dtypes("object").columns] = df[df.select_dtypes("object").columns].map(
        lambda x: re.sub("\n", "\r", x) if isinstance(x,str) else x, na_action="ignore"
    )
    # Remove any use of the delimiter and quote characters (ASCII 29 and 30) in text fields
    # These control characters should not be used but if they are then remove them
    # In most circumstances these characters don't render, so it should make no difference
    df[df.select_dtypes("object").columns] = df[df.select_dtypes("object").columns].map(
        lambda x: re.sub("[" + chr(29) + chr(30) + "]", "", x) if isinstance(x,str) else x, na_action="ignore"
    )
    creds = SqlCreds(
        server=db["host"],
        database=db["database"],
        username=db["user"],
        password=db["password"],
    )
    to_sql(
        df=df,
        table_name=f"new_{target['target_table']}",
        schema=target["target_schema"],
        creds=creds,
        index=False,
        if_exists="append",
        delimiter=chr(29),
        quotechar=chr(30),
        debug=True,
    )
    logger.info(f"Data load to {new_target_table} completed")
    status.did_work()

    # Verify row counts
    logger.info(f"Verifying row counts in {new_target_table} are equal to dataframe")
    db_row_count = synapse.query(f"SELECT COUNT(*) FROM {new_target_table}")[0][0]
    if db_row_count != df.shape[0]:
        raise RuntimeError(
            f"""Verification failed. Synapse table {new_target_table} has {db_row_count} 
            rows but pandas dataframe has {df.shape[0]} rows."""
        )
    logger.info(
        f"Verification passed. Both table and dataframe have {db_row_count} rows."
    )
    status["row_count"] = db_row_count

    # Create new2_{target_table} with LF characters replaced back in
    logger.info(f"Create table {new2_target_table}")
    select_list = []
    for col in df.columns.to_list():
        if pd.api.types.is_object_dtype(df[col]):
            line = f"REPLACE([{col}], CHAR(13), CHAR(10)) as [{col}]"
        else:
            line = f"[{col}]"
        select_list.append(line)

    synapse.execute(
        f"""
        CREATE TABLE {new2_target_table} WITH 
        (
        DISTRIBUTION = ROUND_ROBIN
        ,CLUSTERED COLUMNSTORE INDEX
        )
        AS SELECT 
        {', '.join(select_list)}
        FROM {new_target_table}
        """
    )

    # Remove new_target_table, it's no longer needed
    logger.info(f"Dropping table {new_target_table}")
    synapse.execute(
        f"""
        IF OBJECT_ID (N'{new_target_table}', N'U') IS NOT NULL  
        DROP TABLE {new_target_table}; 
        """
    )

    # Rename original table and rename new table to replace it
    # If there is already a table called old_{target_table}, drop it
    logger.info(f"Dropping table {old_target_table}")
    synapse.execute(
        f"""
        IF OBJECT_ID (N'{old_target_table}', N'U') IS NOT NULL  
        DROP TABLE {old_target_table}; 
        """
    )
    logger.info(f"Renaming {target_table} to old_{target['target_table']}")
    synapse.execute(f"RENAME OBJECT {target_table} TO old_{target['target_table']}")
    logger.info(f"Renaming {new2_target_table} to {target['target_table']}")
    synapse.execute(f"RENAME OBJECT {new2_target_table} TO {target['target_table']}")
