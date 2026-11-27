"""
Exercicio 2
"""

comprimento = float(input("Comprimento: ").strip().replace(",", "."))
largura = float(input("Largura: ").strip().replace(",", "."))
altura = float(input("Altura: ").strip().replace(",", "."))

if comprimento <= 0 or largura <= 0 or altura <= 0:
    raise ValueError("As medidas devem ser maiores que zero.")

volume = comprimento * largura * altura
print(f"Volume: {volume:.2f} m³")