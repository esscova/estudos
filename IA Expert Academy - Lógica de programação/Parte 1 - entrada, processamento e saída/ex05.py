"""
EXERCICIO 05
"""

CONSUMO_KM_L = 12

tempo = float(input("Tempo de viagem (horas): ").strip().replace(",", "."))
velocidade_media = float(input("Velocidade média (km/h): ").strip().replace(",", "."))

if tempo <= 0 or velocidade_media <= 0:
    raise ValueError("Tempo e velocidade devem ser maiores que zero.")

distancia = tempo * velocidade_media
litros_usados = distancia / CONSUMO_KM_L

print("\n================")
print(f"Velocidade média: {velocidade_media:.2f} km/h")
print(f"Tempo gasto: {tempo:.2f} h")
print(f"Distância percorrida: {distancia:.2f} km")
print(f"Litros utilizados: {litros_usados:.2f} L")