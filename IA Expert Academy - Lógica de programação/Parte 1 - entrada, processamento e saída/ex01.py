"""
Exercicio 1
"""

celsius = float(input("Temperatura em Celsius: ").strip().replace(",", "."))
fahrenheit = (9 * celsius + 160) / 5
print(f"Temperatura em Fahrenheit: {fahrenheit:.1f} °F")