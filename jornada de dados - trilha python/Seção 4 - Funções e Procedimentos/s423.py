"""
  SECAO: 4 - FUNÇÕES E PROCEDIMENTOS
  EXERCICIO: 23
  TEMA: ARGS E KWARGS JUNTOS
  AUTOR: WELLINGTON M. SANTOS
  DATA: 2026-10-16
"""

def registrar_partida(time_a:str, time_b:str, *args, **kwargs) -> None:
  """
  Função para registrar uma partida.

  Args:
    time_a (str): Nome do primeiro time.
    time_b (str): Nome do segundo time.
    *args: Argumentos posicionais.
    **kwargs: Argumentos nomeados.
    estadio (str): Nome do estádio.
    cidade (str): Cidade do estádio.

  Returns:
    None

  Exemplo:
    >>> registrar_partida('Brasil', 'Argentina', 'Gols marcados', 'Cartão amarelo', 'Cartão vermelho', estadio='Maracanã', cidade='Rio de Janeiro')
    Partida entre Brasil e Argentina
    Eventos:
    - Gols marcados
    - Cartão amarelo
    - Cartão vermelho
    Local de partida:
    - Estádio: Maracanã
    - Cidade: Rio de Janeiro
  """

  print(f'Partida entre {time_a} e {time_b}')
  print('-'*30)
  print(f'Eventos:')
  for evento in args:
    print(f'- {evento}')
  print('-'*30)
  print(f'Local de partida:')
  for chave, valor in kwargs.items():
    print(f'{chave}: {valor}')


if __name__ == '__main__':
  registrar_partida('Brasil',
                    'Argentina',
                    'Gols marcados',
                    'Cartão amarelo',
                    'Cartão vermelho',
                    estadio='Maracanã',
                    cidade='Rio de Janeiro'
                    )
