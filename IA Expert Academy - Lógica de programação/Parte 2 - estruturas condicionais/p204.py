"""
ESTRUTURAS CONDICIONAIS
EX. 04
"""

try:
    num1 = float(input('Digite o primeiro número: ').replace(',', '.'))
    num2 = float(input('Digite o segundo número: ').replace(',', '.'))
    op = int(input("Operações\n[1] SOMA [2] SUBTRAÇÃO [3] MULTIPLICAÇÃO [4] DIVISÃO\n"))

    match op:
        case 1:
            print(f'SOMA: {num1} + {num2} = {num1 + num2}')
        case 2:
            print(f'SUBTRAÇÃO: {num1} - {num2} = {num1 - num2}')
        case 3:
            print(f'MULTIPLICAÇÃO: {num1} x {num2} = {num1 * num2}')
        case 4:
            if num2 == 0:
                raise ZeroDivisionError('Erro: Não é possível dividir por zero.')
            print(f'DIVISÃO: {num1} / {num2} = {num1 / num2}')
        case _:
            raise ValueError('Erro: Operação inválida. Escolha de 1 a 4.')

except ValueError as erro:
    if 'Erro:' in str(erro):
        print(erro)
    else:
        print('Erro: Por favor, digite números válidos.')
except ZeroDivisionError as erro:
    print(erro)