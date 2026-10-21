"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 18
  TEMA: VARIOS ARGUMENTOS COM ARGS
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-16
"""

def listar_jogadores(*jogadores:str) -> None:
  """
  Função para listar jogadores.

  Args:
    *jogadores (str): Jogadores a serem listados.

  Returns:
    None

  Exemplo:
    >>> listar_jogadores('Obina', 'Etoo', 'Dunga')
    Obina
    Etoo
    Dunga
  """
  for jogador in jogadores:
    print(jogador)


if __name__ == '__main__':
  listar_jogadores('Tafarel', 'Leonardo','Dunga', 'Branco', 'Mauro Silva', 'Raí', 'Romário', 'Bebeto')
  print('-'*30)
  listar_jogadores('Obina', 'Etoo')
  print('-'*30)
  listar_jogadores('Neymar')
