"""
ESTRUTURAS DE REPETIÇÃO
EX. 04
"""

# Validação da primeira nota
while True:
  try:
    nota1 = float(input("Digite a primeira nota (0 a 10): ").strip().replace(",", "."))
    if 0 <= nota1 <= 10:
      break
    print("Nota inválida! A nota deve estar entre 0 e 10.")
  except ValueError:
    print("Por favor, digite um número válido.")

# Validação da segunda nota
while True:
  try:
    nota2 = float(input("Digite a segunda nota (0 a 10): ").strip().replace(",", "."))
    if 0 <= nota2 <= 10:
      break
    print("Nota inválida! A nota deve estar entre 0 e 10.")
  except ValueError:
    print("Por favor, digite um número válido.")

media = (nota1 + nota2) / 2
print(f'Média final: {media:.2f}')