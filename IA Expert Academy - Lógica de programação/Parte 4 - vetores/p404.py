"""
VETORES
EX 04
"""

vetor_A = []
negativos = 0

for i in range(10):
  while True:
    try:
      valor = float(input(f"Digite um valor numérico [{i+1}/10]: ").strip().replace(',', '.'))
      vetor_A.append(valor)
      if valor < 0:
        negativos += 1
      break
    except ValueError:
      print('Por favor, digite um valor numérico válido.')

#apresentar 
somatorio = sum(vetor_A)
media = somatorio / len(vetor_A)

print('\n' + '='*30)
print(f'Somatório         : {somatorio:.2f}')
print(f'Média aritmética  : {media:.2f}')
print(f'Total de negativos: {negativos}')
print('='*30)