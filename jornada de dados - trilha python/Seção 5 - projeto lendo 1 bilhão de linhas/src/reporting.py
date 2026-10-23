
from typing import Any

from loguru import logger


def report_results(
    benchmark_results: list[dict[str, Any]],
) -> None:
    """Registra o resumo dos benchmarks e compara os resultados."""

    successful = [
        item for item in benchmark_results
        if item["success"]
    ]

    failed = [
        item for item in benchmark_results
        if not item["success"]
    ]

    logger.info("=" * 60)
    logger.info("RELATÓRIO FINAL DOS BENCHMARKS")
    logger.info("=" * 60)

    if not successful:
        logger.error("Nenhum processador concluiu com sucesso.")
        return

    reference = next(
        (
            item for item in successful
            if item["name"] == "Python nativo"
        ),
        None,
    )

    reference_result = reference["result"] if reference else None

    for item in successful:
        logger.info(
            "{} | Tempo: {:.2f} s",
            item["name"],
            item["elapsed_seconds"],
        )

        if reference is None:
            logger.warning(
                "Não foi possível validar '{}': "
                "o Python nativo não concluiu.",
                item["name"],
            )
        elif item["name"] == "Python nativo":
            logger.info("Implementação de referência.")
        elif item["result"] == reference_result:
            logger.success(
                "{}: resultado idêntico ao Python nativo.",
                item["name"],
            )
        else:
            logger.error(
                "{}: resultado diferente do Python nativo.",
                item["name"],
            )

    for item in failed:
        logger.error(
            "{} falhou após {:.2f} s. Erro: {}",
            item["name"],
            item["elapsed_seconds"],
            item["error"],
        )

    fastest = min(
        successful,
        key=lambda item: item["elapsed_seconds"],
    )

    logger.success(
        "Menor tempo observado: {} ({:.2f} s).",
        fastest["name"],
        fastest["elapsed_seconds"],
    )
