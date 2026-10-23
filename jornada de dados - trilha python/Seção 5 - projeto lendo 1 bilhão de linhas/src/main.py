
import sys

from loguru import logger

from config import LOG_DIR, LOG_FILE, MEASUREMENTS_FILE
from src.benchmark import run_benchmark
from src.generator import generate_measurements
from src.reporting import report_results
from src.processors import (
    duckdb_processor,
    pandas_processor,
    polars_processor,
    python_native,
)


def configure_logging() -> None:
    """Configura os logs no terminal e em arquivo."""
    LOG_DIR.mkdir(parents=True, exist_ok=True)

    logger.remove()

    log_format = (
        "{time:YYYY-MM-DD HH:mm:ss} | "
        "{level:<8} | {message}"
    )

    logger.add(
        sys.stderr,
        format=log_format,
        level="INFO",
    )

    logger.add(
        LOG_FILE,
        format=log_format,
        level="DEBUG",
        rotation="10 MB",
        retention="7 days",
        encoding="utf-8",
    )


def ensure_measurements_file() -> None:
    """Gera as medições apenas quando o arquivo não existe."""
    if MEASUREMENTS_FILE.is_file():
        size_mb = MEASUREMENTS_FILE.stat().st_size / (1024 ** 2)

        logger.info("Arquivo de medições encontrado.")
        logger.info("Caminho: {}", MEASUREMENTS_FILE)
        logger.info("Tamanho: {:.2f} MiB", size_mb)
        return

    logger.warning("Arquivo não encontrado. Gerando medições.")
    generate_measurements()


def run() -> None:
    """Coordena a geração, os benchmarks e o relatório."""
    configure_logging()

    logger.info("=" * 60)
    logger.info("BENCHMARK DE PROCESSAMENTO DE DADOS")
    logger.info("=" * 60)

    ensure_measurements_file()

    processors = [
        ("Python nativo", python_native.process),
        ("Pandas", pandas_processor.process),
        ("Polars", polars_processor.process),
        ("DuckDB", duckdb_processor.process),
    ]

    benchmark_results = []

    for name, processor in processors:
        result = run_benchmark(
            name=name,
            processor=processor,
            file_path=MEASUREMENTS_FILE,
        )
        benchmark_results.append(result)

    report_results(benchmark_results)

    logger.info("Execução finalizada.")


if __name__ == "__main__":
    try:
        run()
    except KeyboardInterrupt:
        logger.warning("Execução interrompida pelo usuário.")
        sys.exit(130)
    except Exception:
        logger.exception("Erro fatal na aplicação.")
        sys.exit(1)
