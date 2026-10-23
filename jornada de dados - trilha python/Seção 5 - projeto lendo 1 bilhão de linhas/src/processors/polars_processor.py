
from pathlib import Path

import polars as pl
from loguru import logger


def process(file_path: Path) -> dict[str, dict[str, float]]:
    """
    Processa as medições com Polars usando execução lazy.
    """
    logger.info("Processando arquivo com Polars: {}", file_path)

    df = pl.scan_csv(
        file_path,
        separator=";",
        has_header=False,
        schema={
            "station": pl.String,
            "temperature": pl.Float64,
        },
    )

    # Executa validações antes das agregações.
    invalid_rows = (
        df.filter(
            pl.col("station").is_null()
            | (pl.col("station").str.strip_chars() == "")
            | pl.col("temperature").is_null()
            | ~pl.col("temperature").is_finite()
        )
        .select(pl.len())
        .collect()
        .item()
    )

    if invalid_rows:
        raise ValueError(
            f"O arquivo contém {invalid_rows} linha(s) inválida(s)."
        )

    grouped = (
        df.group_by("station")
        .agg(
            pl.col("temperature").min().alias("min"),
            pl.col("temperature").mean().round(1).alias("mean"),
            pl.col("temperature").max().alias("max"),
        )
        .sort("station")
        .collect()
    )

    results = {
        row["station"]: {
            "min": float(row["min"]),
            "mean": float(row["mean"]),
            "max": float(row["max"]),
        }
        for row in grouped.to_dicts()
    }

    logger.info("Polars processou {} estações.", len(results))

    return results
