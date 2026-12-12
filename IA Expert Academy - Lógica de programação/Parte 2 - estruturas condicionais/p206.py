"""
ESTRUTURAS CONDICIONAIS
EX. 06
"""
try:
    letra = input('Digite uma letra: ').strip().lower()

    if not letra:
        raise ValueError('Nenhuma letra foi digitada.')

    if len(letra) > 1:
        raise ValueError('Por favor, digite apenas uma única letra.')

    if not letra.isalpha():
        raise ValueError('O caractere digitado não é uma letra válida.')

    vogais = ['a', 'e', 'i', 'o', 'u']

    if letra in vogais:
        print(f'A letra "{letra}" é uma vogal.')
    else:
        print(f'A letra "{letra}" é uma consoante.')

except ValueError as erro:
    print(f'Erro: {erro}')
except Exception as e:
    print(f'Erro inesperado: {e}')