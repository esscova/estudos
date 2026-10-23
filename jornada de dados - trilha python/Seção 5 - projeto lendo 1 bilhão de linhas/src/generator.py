
import random
import time
from pathlib import Path
from loguru import logger

from config import (
    BATCH_SIZE,
    MAX_TEMP,
    MEASUREMENTS_FILE,
    MIN_TEMP,
    NUM_RECORDS,
    STATIONS_FILE,
)


def load_station_names(file_path: Path = STATIONS_FILE) -> list[str]:
    """Carrega os nomes das estações meteorológicas do arquivo CSV."""
    stations = []

    with file_path.open("r", encoding="utf-8") as file:
        for line in file:
            line = line.strip()

            if not line or line.startswith("#"):
                continue

            station = line.split(";")[0].strip()

            if station:
                stations.append(station)

    # Remove duplicatas sem alterar a ordem original
    stations = list(dict.fromkeys(stations))

    if not stations:
        raise ValueError(
            f"Nenhuma estação meteorológica encontrada em: {file_path}"
        )

    return stations



def generate_measurements() -> None:
    """Gera as medições meteorológicas no arquivo configurado."""
    stations = load_station_names()

    MEASUREMENTS_FILE.parent.mkdir(parents=True, exist_ok=True)

    logger.info("Iniciando a geração das medições.")
    logger.info("Estações disponíveis: {}", len(stations))
    logger.info("Registros previstos: {}", f"{NUM_RECORDS:,}")

    start_time = time.perf_counter()
    total_batches = (NUM_RECORDS + BATCH_SIZE - 1) // BATCH_SIZE

    with MEASUREMENTS_FILE.open(
        "w",
        encoding="utf-8",
        buffering=1024 * 1024,
    ) as file:
        for batch_number, start in enumerate(
            range(0, NUM_RECORDS, BATCH_SIZE),
            start=1,
        ):
            batch_size = min(BATCH_SIZE, NUM_RECORDS - start)

            selected_stations = random.choices(
                stations,
                k=batch_size,
            )

            measurements = (
                f"{station};{random.uniform(MIN_TEMP, MAX_TEMP):.1f}\n"
                for station in selected_stations
            )

            file.writelines(measurements)

            logger.debug(
                "Lote {}/{} concluído.",
                batch_number,
                total_batches,
            )

    elapsed = time.perf_counter() - start_time
    file_size_mb = MEASUREMENTS_FILE.stat().st_size / (1024 ** 2)

    logger.success(
        "Geração concluída: {} registros em {:.2f} segundos.",
        f"{NUM_RECORDS:,}",
        elapsed,
    )
    logger.info("Arquivo gerado: {}", MEASUREMENTS_FILE)
    logger.info("Tamanho do arquivo: {:.2f} MiB", file_size_mb)