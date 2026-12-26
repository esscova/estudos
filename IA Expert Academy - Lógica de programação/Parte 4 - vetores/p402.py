"""
VETORES
EX 02
"""

#vetor A de 10 inteiros
vetor_A = []
for i in range(10):
    while True:
        try:
            valor = int(input(f"Digite um inteiro [{i+1}/10]: "))
            vetor_A.append(valor)
            break
        except ValueError:
            print("Por favor, digite um número inteiro válido.")

#ler X
while True:
    try:
        X = int(input("Digite o valor de X para buscar: "))
        break
    except ValueError:
        print("Por favor, digite um número inteiro válido.")

#busca linear
if X in vetor_A:
    print("Achei")
else:
    print("Não achei")