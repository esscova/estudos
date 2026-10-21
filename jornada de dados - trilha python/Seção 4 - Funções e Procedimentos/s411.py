"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 11
  TEMA: ARGUMENTOS POSICIONAIS
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-14
"""

def apresentar_jogador(nome:str, posicao:str) -> None:
  """
  Função para exibir a apresentação do jogador.
  
  Args:
    nome (str): Nome do jogador.
    posicao (str): Posição do jogador.
  
  Returns:
    None
  
  Exemplo de uso:
    >>> apresentar_jogador(nome="Obina", posicao="Melhor que Etoo")
    Jogador: Obina | Posição: Melhor que Etoo.
  """
  print(f'Jogador: {nome} | Posição: {posicao}.')
  

if __name__ == '__main__':
  apresentar_jogador(nome="Obina", posicao="Melhor que Etoo")
  
