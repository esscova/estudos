"""
Exercicio 03
"""

base = float(input("Base: ").strip().replace(",", "."))
altura = float(input("Altura: ").strip().replace(",", "."))

if base <= 0 or altura <= 0:
    raise ValueError("As medidas devem ser maiores que zero.")

area = (base * altura) / 2
print(f"Área: {area:.2f} m²")