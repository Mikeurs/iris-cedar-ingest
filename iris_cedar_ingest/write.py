"""Write pandas dataframes to Synapse via bcp utility"""

import logging
import pandas as pd
from bcpandas import SqlCreds, to_sql


logger = logging.getLogger("write")


def write(df: pd.DataFrame, db: dict, target: dict):
    logging.info("Starting to insert records")
    creds = SqlCreds(
        server=db["host"],
        database=db["database"],
        username=db["user"],
        password=db["password"],
    )
    to_sql(
        df=df,
        table_name=target["target_table"],
        schema=target["target_schema"],
        creds=creds,
        index=False,
        if_exists="append",
        delimiter="«",
        quotechar="»",
        bcp_path="/opt/mssql-tools/bin/bcp",
    )
    logging.info("Completed records insertion")
