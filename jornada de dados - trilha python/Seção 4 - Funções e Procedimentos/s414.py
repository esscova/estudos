"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 14
  TEMA: POSICIONAIS E NOMEADOS
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-15
"""

def registrar_gol(jogador:str, time:str, minuto:int) -> None:
  """
  Função para registrar um gol.

  Args:
    jogador (str): Nome do jogador.
    time (str): Nome do time.
    minuto (int): Minuto do gol.

  Returns:
    None
  
  Exemplo:
    >>> registrar_gol(jogador='Obina', time='Brasil', minuto=10)
    Obina marcou para o Brasil aos 10 minutos.
  """
  print(f'{jogador} marcou para o {time} aos {minuto} minutos')
  
if __name__ == '__main__':
  registrar_gol(jogador='Obina', time='Brasil', minuto=10)
