
from pathlib import Path

from loguru import logger


def process(file_path: Path) -> dict[str, dict[str, float]]:
    """
    Processa as medições usando recursos nativos do Python.

    Cada linha deve seguir o formato:
        estação;temperatura

    Retorna:
        Dicionário com temperatura mínima, média e máxima por estação.
    """
    # estação -> [mínima, soma, máxima, quantidade]
    aggregates: dict[str, list[float]] = {}

    logger.info("Processando arquivo com Python nativo: {}", file_path)

    with file_path.open("r", encoding="utf-8") as file:
        for line_number, line in enumerate(file, start=1):
            line = line.strip()

            if not line:
                continue

            try:
                station, temperature_text = line.split(";", maxsplit=1)
                station = station.strip()
                temperature = float(temperature_text)

                if not station:
                    raise ValueError("Nome da estação vazio")

            except ValueError as exc:
                raise ValueError(
                    f"Linha inválida {line_number}: {line!r}"
                ) from exc

            if station not in aggregates:
                aggregates[station] = [
                    temperature,
                    temperature,
                    temperature,
                    1,
                ]
                continue

            stats = aggregates[station]
            stats[0] = min(stats[0], temperature)
            stats[1] += temperature
            stats[2] = max(stats[2], temperature)
            stats[3] += 1

    results = {}

    for station, (minimum, total, maximum, count) in aggregates.items():
        results[station] = {
            "min": minimum,
            "mean": round(total / count, 1),
            "max": maximum,
        }

    # Ordenação por nome da estação para padronizar a saída.
    results = dict(sorted(results.items()))

    logger.info(
        "Python nativo processou {} estações.",
        len(results),
    )

    return results