"""
VETORES
EX 01
"""

#ler vetor A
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
        X = int(input("Digite um valor para X: "))
        break
    except ValueError:
        print("Por favor, digite um número inteiro válido.")

#identificar e imprimir todos os indices do vetor A nos quais o valor é igual a X
encontrou = False
for indice, valor in enumerate(vetor_A):
    if valor == X:
        print(f'O valor X ({X}) foi encontrado no índice: {indice}')
        encontrou = True

if not encontrou:
    print(f'O valor X ({X}) não foi encontrado em nenhuma posição do vetor A.')