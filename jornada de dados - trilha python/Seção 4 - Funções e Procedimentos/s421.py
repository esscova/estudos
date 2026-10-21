"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 21
  TEMA: ARGUMENTOS COM KWARGS
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-16
"""

def  mostrar_jogador(**kwargs) -> None:
  """
  Função para mostrar jogador

  Args:
    **kwargs: Argumentos nomeados
    nome (str): Nome do jogador
    idade (int): Idade do jogador
    posição (str): Posição do jogador
    
  Returns:
    None
  
  Exemplo:
    >>> mostrar_jogador(nome='Obina', idade=50, posição='Melhor que Etoo')
    Nome: Obina
    Idade: 50
    Posição: Melhor que Etoo
  """
  for chave, valor in kwargs.items():
    print(f'{chave}: {valor}')


if __name__ == '__main__':
  mostrar_jogador(nome='Obina', idade=50, posição='Melhor que Etoo')
