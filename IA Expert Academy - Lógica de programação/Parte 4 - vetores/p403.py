"""
VETORES 
EX. 03
"""

vetor_A = []
vetor_B = []

for i in range(10):
  while True:
    try:
      valor = float( input(f"Digite um valor real [{i+1}/10]: ").replace(',','.'))
      vetor_A.append(valor)
      vetor_B.append(valor**3)
      break
    except ValueError:
      print('Por favor, digite um valor real válido.')

#apresentar
print(f"\n{'Vetor A':<15} | {'Vetor B (Cubo)':<15}")
print("-" * 35)
for a, b in zip(vetor_A, vetor_B):
    print(f"{a:<15.4f} | {b:<15.4f}")