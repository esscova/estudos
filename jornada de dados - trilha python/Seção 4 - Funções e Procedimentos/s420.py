"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 20
  TEMA: PARÂMETRO NORMAL E ARGS
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-16
"""

def convocar_selecao(pais:str, *jogadores:str) -> None:
  """
  Função para convocar uma seleção.

  Args:
    pais (str): País da seleção.
    *jogadores (str): Jogadores da seleção.

  Returns:
    None
  
  Exemplo:
    >>> convocar_selecao('Argentina', 'Batistuta', 'Mancuso', 'Caniggia', 'Simeone', 'Ortega')
    Convocar a seleção Argentina
    Jogador: Batistuta
    Jogador: Mancuso
    Jogador: Caniggia
    Jogador: Simeone
    Jogador: Ortega
  """
  print('-'*30)
  print(f'Convocar a seleção: {pais}')
  print('-'*30)
  for jogador in jogadores:
    print(f'Jogador: {jogador}')


if __name__ == '__main__':
  convocar_selecao('Argentina', 'Batistuta', 'Mancuso', 'Caniggia', 'Simeone', 'Ortega')
  convocar_selecao('Brasil', 'Romário', 'Ronaldo', 'Rivaldo', 'Ronaldinho Gaúcho', 'Roberto Carlos', 'Cafu')
