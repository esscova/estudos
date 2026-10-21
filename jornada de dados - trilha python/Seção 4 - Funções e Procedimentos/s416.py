"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 16
  TEMA: MULTIPLOS PARAMETROS DEFAULT
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-15
"""

def registrar_jogador(nome_posicao:str='Não informada', titular:bool=False) -> None:
  """
  Função para registrar um jogador.

  Args:
    nome_posicao (str, optional): Nome e posição do jogador. Defaults to 'Não informada'.
    titular (bool, optional): Indica se o jogador é titular. Defaults to False.

  Returns:
    None
  
  Exemplo:
    >>> registrar_jogador(nome_posicao='Obina', titular=True)
    Obina é titular.
  """
  if titular:
    print(f'{nome_posicao} é titular.')
  else:
    print(f'{nome_posicao} não é titular.')


if __name__ == '__main__':
  registrar_jogador(nome_posicao='Obina', titular=True)
  registrar_jogador(nome_posicao='Obina')
  registrar_jogador()
