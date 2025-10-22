"""Orchestrate the ingestion process."""

import logging
import getpass
import datetime
from iris_cedar_ingest.oracle_database import OracleDatabase
from iris_cedar_ingest.pyodbc_database import PyodbcDatabase
from iris_cedar_ingest.status import Status
from iris_cedar_ingest.write import write

logger = logging.getLogger("orchestrator")


def orchestrate(config: dict, secrets: dict) -> None:
    """Orchestrate the ingestion process

    Args:
        config (dict): Config data to use for this run
        secrets (dict): Secrets/credentials
    """
    queries = [x for x in config["queries"] if x["active"]]

    logger.info(
        f"Ingestion Orchestrator started. Config has {len(queries)} active queries."
    )

    # Connect to status database
    Status.connect("iris_cedar_ingest", secrets["status_connection_str"])

    # Connect to CEDAR database
    cedar = OracleDatabase(secrets["cedar_connection"])
    cedar.execute("BEGIN APPS.INIT_GVA('CTMS','', 'NA/Dummy'); END;")

    # Connect to Synapse database
    synapse = PyodbcDatabase(secrets["synapse_conn_str"])

    # Run ingestion
    for i, query in enumerate(queries, 1):
        query_status = Status(query["target_table"])
        logger.info(
            f"Beginning ingestion on query {query['target_table']} ({i} of {len(queries)})"
        )
        # pylint: disable=broad-exception-caught
        # Catch any exception for the given query, log it, and move to the next
        try:
            with open(query["file"], "r", encoding="utf8") as f:
                sql = f.read()
            logger.info("Querying and fetching all data from CEDAR")
            cedar.execute(sql)
            df = cedar.fetchall(df=True)
            logger.info(f"Query successful. Data has {df.shape[0]} rows.")
            if df.shape[0] == 0:
                raise RuntimeError(
                    f"No data returned from CEDAR query {query['target_table']}"
                )
            update_control(synapse, query["target_table"], False)
            logger.info(f"Column types {df.dtypes}")
            write(df, synapse, secrets["synapse"], query, query_status)
            update_control(synapse, query["target_table"], True)
        except Exception as e:
            logger.exception(e)
            logger.warning(f"Ingestion failed for query {query['target_table']}.")
            query_status.error(repr(e))
        else:
            logger.info(f"Ingestion complete for {query['target_table']}")
        query_status.write()

    Status.write_process_status()
    Status.close()
    synapse.close()
    cedar.close()


def update_control(synapse: PyodbcDatabase, table: str, load_status: bool):
    """Set the status for a table in the control table

    Args:
        synapse (PyodbcDatabase): database connection
        table (str): Name of table (schema not included)
        load_status (bool): status to set (set to False during update)
    """
    user = getpass.getuser()
    timestamp = datetime.datetime.utcnow().strftime("%Y-%m-%d %H:%M:%S")
    query = f"""
    IF NOT EXISTS  (SELECT * 
                    FROM iris_import.load_control
                    WHERE process_name = '{table}')
        INSERT INTO iris_import.load_control
                (process_name, load_status, etl_by, etl_at)
        VALUES  ('{table}', {int(load_status)}, '{user}', '{timestamp}')
    ELSE
        UPDATE iris_import.load_control
        SET 
            load_status = {int(load_status)},
            etl_by='{user}',
            etl_at='{timestamp}'
        WHERE process_name = '{table}'
    """
    synapse.execute(query)
    logger.info(f"Control table updated: {table} set to {load_status=}")
