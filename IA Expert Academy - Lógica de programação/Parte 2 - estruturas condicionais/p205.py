"""
ESTRUTURAS CONDICIONAIS
EX. 05
"""
try:
    num = int( input("Digite um número inteiro: ") )

    if (num >=1) and (num <=9):
        print("O valor está na faixa permitida")
    else:
      print("O valor está fora da faixa permitida")

except ValueError as erro:
    print('Erro: ', erro)