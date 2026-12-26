"""
VETORES
EX 05
"""

vetor_nomes = []
vetor_notas = []
TOTAL_ALUNOS = 5

for i in range(TOTAL_ALUNOS):
  print(f"\n--- Cadastro do Aluno [{i+1}/{TOTAL_ALUNOS}] ---")
  
  #nome
  while True:
    nome = input("Digite o nome: ").strip()
    if len(nome) >= 3:
      vetor_nomes.append(nome)
      break
    print('O nome precisa de pelo menos 3 letras.')
  
  #nota
  while True:
    try:
      nota = float(input("Digite a nota: ").strip().replace(',', '.'))
      if 0 <= nota <= 10:
        vetor_notas.append(nota)
        break
      print("A nota deve ser um valor entre 0 e 10.")
    except ValueError:
      print("Digite uma nota válida (número real).")

#apresentar
print(f"\n{'Aluno':<20} | {'Nota':<10}")
print("-" * 33)
for nome, nota in zip(vetor_nomes, vetor_notas):
  print(f"{nome:<20} | {nota:<10.2f}")