"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 22
  TEMA: PARAMETRO NORMAL E KWARGS
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-16
"""

def cadastrar_time(nome:str, **kwargs) -> None:
  """
  Função para cadastrar um time.

  Args:
    nome (str): Nome do time.
    **kwargs: Argumentos nomeados.
    cidade (str): Cidade do time.
    estadio (str): Estádio do time.
    
  Returns:
    None
  
  Exemplo:
    >>> cadastrar_time(nome='Bangu', estado='RJ')
    Nome: Bangu
    estado: RJ
  """
  print(f'Nome: {nome}')
  for chave, valor in kwargs.items():
    print(f'{chave.capitalize()}: {valor.capitalize()}')


if __name__ == '__main__':
  cadastrar_time(nome='América Football Club', 
                 cidade='Mesquita',
                 estado='Rio de Janeiro',
                 estadio='Giulite Coutinho')
