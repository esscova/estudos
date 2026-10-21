"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 19
  TEMA: TRABALHANDO COM OS VALORES DE ARGS
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-16
"""

def somar_gols(*args:int) -> int:
  """
  Função para somar gols.

  Args:
    *args (int): Gols a serem somados.

  Returns:
    int: Soma dos gols.

  Exemplo:
    >>> somar_gols(1, 2, 3, 4, 5)
    15
  """
  return sum(args)


if __name__ == '__main__':
  print(somar_gols(1, 2, 3, 4, 5))
  print(somar_gols(10, 20, 30, 40, 50))
  print(somar_gols(100, 200, 300, 400, 500))
