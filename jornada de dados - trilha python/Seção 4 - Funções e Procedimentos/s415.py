"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 15
  TEMA: PARAMETROS DEFAULT
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-15
"""

def criar_partida(time_a:str, time_b:str, estadio='Estadio Nacional') -> None:
  """
  Função para criar uma partida.

  Args:
    time_a (str): Nome do primeiro time.
    time_b (str): Nome do segundo time.
    estadio (str, optional): Nome do estádio. Defaults to 'Estadio Nacional'.

  Returns:
    None
  
  Exemplo:
    >>> criar_partida(time_a='Brasil', time_b='Argentina', estadio='Maracanã')
    Partida entre Brasil e Argentina no Maracanã.
  """
  print(f'Partida entre {time_a} e {time_b} no {estadio}.')


if __name__ == '__main__':
  criar_partida(time_a='Brasil', time_b='Argentina', estadio='Maracanã')
  criar_partida(time_a='Brasil', time_b='Argentina')
