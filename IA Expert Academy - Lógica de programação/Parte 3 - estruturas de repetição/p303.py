"""
ESTRUTURAS DE REPETIÇÃO
EX. 03
"""
negativos = 0
contador = 1

while(contador<=5):
  try:
    A = int( input(f"Digite o {contador}º número: "))
    if A < 0:
      negativos+= 1
    contador += 1
  except ValueError:
    print('Por favor, digite um número inteiro válido.')
  except Exception as e:
    print(f'Erro inesperado {e}')

print(f'Total de negativos: {negativos}' if negativos else 'Nenhum negativo foi digitado.')