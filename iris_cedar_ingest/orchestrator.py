"""Orchestrate the ingestion process."""

import logging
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
    cedar.execute("BEGIN APPS.INIT_GVA('CTMS_CDA'  ,'', 'NA/Dummy'); END;")

    # Connect to Synapse database
    synapse = PyodbcDatabase(secrets["synapse_conn_str"])

    # Run ingestion
    for i, query in enumerate(queries, 1):
        query_status = Status(f"Ingest {query['name']}")
        logger.info(f"Beginning ingestion on query {i} of {len(queries)}")
        # pylint: disable=broad-exception-caught
        # Catch any exception for the given study, log it, and move to the next study
        try:
            with open(query["file"], "r", encoding="utf8") as f:
                sql = f.read()
            cedar.execute(sql)
            df = cedar.fetchall(df=True)
            # Truncate the table
            synapse.execute(
                f"TRUNCATE TABLE {query['target_schema']}.{query['target_table']};"
            )
            # Write with BCP
            write(df, secrets["synapse"], query)
        except Exception as e:
            logger.exception(e)
            logger.warning(f"Ingestion failed for query {query['name']}.")
            query_status.error(repr(e))
        query_status.write()

    Status.write_process_status()
    Status.close()
    synapse.close()
    cedar.close()
