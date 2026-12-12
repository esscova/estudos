"""
ESTRUTURAS CONDICIONAIS
EX. 03
"""

try:
    idade = int(input('Digite sua idade: '))

    if idade < 0:
        raise ValueError('Erro: A idade não pode ser negativa.')

    if idade <= 12:
        print(f'Idade: {idade} anos\nClassificação: Criança')
    elif idade <= 17:
        print(f'Idade: {idade} anos\nClassificação: Adolescente')
    else:
        print(f'Idade: {idade} anos\nClassificação: Adulto')

except ValueError as erro:
    if 'Erro:' in str(erro):
        print(erro)
    else:
        print('A idade deve ser um número inteiro válido.')