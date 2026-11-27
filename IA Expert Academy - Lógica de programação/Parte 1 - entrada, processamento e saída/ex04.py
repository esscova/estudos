"""
Exercicio 04
"""

total_prestacoes = int(input("Total de prestações: ").strip())
if total_prestacoes <= 0:
    raise ValueError("O total de prestações deve ser maior que zero.")

prestacoes_pagas = int(input("Total de prestações pagas: ").strip())
if prestacoes_pagas < 0 or prestacoes_pagas > total_prestacoes:
    raise ValueError("As prestações pagas devem estar entre 0 e o total.")

valor_prestacao = float(input("Valor da prestação: ").strip().replace(",", "."))
if valor_prestacao <= 0:
    raise ValueError("O valor da prestação deve ser maior que zero.")

valor_total = total_prestacoes * valor_prestacao
total_pago = prestacoes_pagas * valor_prestacao
saldo_devedor = valor_total - total_pago

print("\n================")
print(f"Total pago: R$ {total_pago:.2f}")
print(f"Saldo devedor: R$ {saldo_devedor:.2f}")