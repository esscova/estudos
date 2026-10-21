"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 13
  TEMA: ARGUMENTOS NOMEADOS
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-14
"""

def cadastrar_jogador(nome:str, idade:int, posicao:str) -> None:
  """
  Função para simular cadastro de um jogador.

  Args:
    nome (str): Nome do jogador.
    idade (int): Idade do jogador.
    posicao (str): Posição do jogador.

  Returns:
    None
  
  Exemplo:
    >>> cadastrar_jogador(nome='Obina', idade:50, posicao='Melhor que Etoo')
    Jogador: Obina | Idade: 50 | Posição: Melhor que Etoo.
  """
  print(f'Jogador: {nome} | Idade: {idade} | Posição: {posicao}.')
  

if __name__ == '__main__':
  cadastrar_jogador(nome='Obina', idade=50, posicao='Melhor que Etoo')
