"""
ESTRUTURAS CONDICIONAIS
EX.01
"""
try:
    num = int(input("Digite um número inteiro: "))
except ValueError:
    print("O valor deve ser um número inteiro.")
else:
    if num >= 0:
        print("Número positivo")
    else:
        print("Número negativo")