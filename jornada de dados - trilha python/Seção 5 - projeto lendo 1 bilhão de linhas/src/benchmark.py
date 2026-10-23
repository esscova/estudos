
import time
from pathlib import Path
from typing import Any, Callable

from loguru import logger


def run_benchmark(
    name: str,
    processor: Callable[[Path], Any],
    file_path: Path,
) -> dict[str, Any]:
    """
    Executa um processador, mede sua duração e registra o resultado.

    Args:
        name: Nome da implementação testada.
        processor: Função responsável por processar o arquivo.
        file_path: Caminho do arquivo de medições.

    Returns:
        Dicionário com o nome, duração, resultado e status da execução.
    """
    logger.info("Iniciando benchmark: {}", name)

    start_time = time.perf_counter()

    try:
        result = processor(file_path)
        elapsed = time.perf_counter() - start_time

        logger.success(
            "{} concluído em {:.2f} segundos.",
            name,
            elapsed,
        )

        return {
            "name": name,
            "elapsed_seconds": elapsed,
            "result": result,
            "success": True,
            "error": None,
        }

    except Exception as exc:
        elapsed = time.perf_counter() - start_time

        logger.exception(
            "Falha no processador '{}' após {:.2f} segundos.",
            name,
            elapsed,
        )

        return {
            "name": name,
            "elapsed_seconds": elapsed,
            "result": None,
            "success": False,
            "error": str(exc),
        }
