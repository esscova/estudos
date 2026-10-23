
from pathlib import Path

import pandas as pd
from loguru import logger


def process(file_path: Path) -> dict[str, dict[str, float]]:
    """
    Processa as medições com pandas e calcula estatísticas por estação.
    """
    logger.info("Processando arquivo com pandas: {}", file_path)

    df = pd.read_csv(
        file_path,
        sep=";",
        header=None,
        names=["station", "temperature"],
        dtype={"station": "string", "temperature": "float64"},
    )

    if df.empty:
        return {}

    if df["station"].isna().any() or (df["station"].str.strip() == "").any():
        raise ValueError("O arquivo contém nomes de estação vazios.")

    grouped = (
        df.groupby("station", sort=True)["temperature"]
        .agg(["min", "mean", "max"])
        .reset_index()
    )

    grouped["mean"] = grouped["mean"].round(1)

    results = {
        row.station: {
            "min": float(row.min),
            "mean": float(row.mean),
            "max": float(row.max),
        }
        for row in grouped.itertuples(index=False)
    }

    logger.info("Pandas processou {} estações.", len(results))

    return results
