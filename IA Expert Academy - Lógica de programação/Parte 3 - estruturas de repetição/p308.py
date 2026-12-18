"""
ESTRUTURAS DE REPETIÇÃO
EX. 08
"""
negativos = 0

for i in range(5):
  while True:
    try:
      a = int(input(f'Digite o {i+1}º valor: ').strip())
      break 
    except ValueError:
      print('Por favor, digite um número inteiro válido.')

  if a < 0:
    negativos += 1

print(f'\nTotal de negativos: {negativos}' if negativos else '\nSem números negativos registrados.')
