
from pathlib import Path

import duckdb
from loguru import logger


def process(file_path: Path) -> dict[str, dict[str, float]]:
    """
    Processa as medições com DuckDB usando uma consulta SQL.
    """
    logger.info("Processando arquivo com DuckDB: {}", file_path)

    query = """
        SELECT
            station,
            MIN(temperature) AS min,
            ROUND(AVG(temperature), 1) AS mean,
            MAX(temperature) AS max
        FROM read_csv(
            ?,
            delim = ';',
            header = false,
            columns = {
                'station': 'VARCHAR',
                'temperature': 'DOUBLE'
            }
        )
        GROUP BY station
        ORDER BY station
    """

    with duckdb.connect() as connection:
        rows = connection.execute(query, [str(file_path)]).fetchall()

    results = {
        station: {
            "min": float(minimum),
            "mean": float(mean),
            "max": float(maximum),
        }
        for station, minimum, mean, maximum in rows
    }

    logger.info("DuckDB processou {} estações.", len(results))

    return results
