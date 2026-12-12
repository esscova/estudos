"""
ESTRUTURAS CONDICIONAIS
EX. 02
"""

try:
    num1 = int(input("Digite o primeiro número inteiro: "))
    num2 = int(input("Digite o segundo número inteiro: "))
except ValueError:
    print("O valor deve ser um número inteiro.")
else:
    if num1 > num2:
        print(f"O número {num1} é maior que {num2}.")
    elif num1 < num2:
        print(f"O número {num2} é maior que {num1}.")
    else:
        print("Os números são iguais.")