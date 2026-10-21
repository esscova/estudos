"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 17
  TEMA: ALTERARANDO APENAS UM VALOR PADRÃO
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-15
"""

def configurar_camisa(nome:str, numero:int, tamanho:str='M', cor='Rubro-Negra') -> None:
  """
  Função para configurar uma camisa.

  Args:
    nome (str): Nome do jogador.
    numero (int): Número da camisa.
    tamanho (str, optional): Tamanho da camisa. Defaults to 'M'.
    cor (str, optional): Cor da camisa. Defaults to 'Rubro-Negra'.

  Returns:
    None

  Exemplo:
    >>> configurar_camisa('Obina', 10, cor='Preta')    
    Jogador: Obina | Número: 10 | Tamanho: M | Cor: Preta
  """
  print(f'Jogador: {nome} | Número: {numero} | Tamanho: {tamanho} | Cor: {cor}')


if __name__ == '__main__':
  configurar_camisa('Obina', 10, cor='Preta')
  configurar_camisa(nome='Obina', numero=10, cor='Preta')
  configurar_camisa(nome='Obina', numero=10, tamanho='G')
