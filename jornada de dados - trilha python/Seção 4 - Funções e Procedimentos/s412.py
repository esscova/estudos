"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 12
  TEMA: ORDEM DOS ARGUMENTOS
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-14
"""

def mostrar_partida(mandante:str, visitante:str) -> None:
  """
  Função para exibir a partida.

  Args:
    mandante (str): Nome do time mandante.
    visitante (str): Nome do time visitante.
  
  Returns:
    None
  
  Exemplo de uso:
    >>> mostrar_partida(mandante="Brasil", visitante="Argentina")
    Brasil x Argentina
  """
  print(f'{mandante} x {visitante}')
  

if __name__ == '__main__':
  mostrar_partida("Brasil", "Argentina")
  mostrar_partida("Argentina", "Brasil")
