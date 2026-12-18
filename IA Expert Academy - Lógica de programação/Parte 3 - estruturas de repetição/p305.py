"""
ESTRUTURAS DE REPETIÇÃO
EX. 05
"""
print(f"""
-------------------------
- CALCULADORA DE VOLUME -
-------------------------
""")
#loop do processamento
while True:
  try:
    comprimento = float(input("Comprimento (m): ").strip().replace(',', '.'))
    largura     = float(input("Largura (m)    : ").strip().replace(',', '.'))
    altura      = float(input("Altura (m)     : ").strip().replace(',', '.'))

    if comprimento <= 0 or largura <= 0 or altura <= 0:
      print("As medidas devem ser maiores que zero!")
      continue

    volume = comprimento * largura * altura
    print(f"""
    -------------------------
    VOLUME: {volume:.2f} m³
    -------------------------
    """)
  except ValueError:
    print("Por favor, digite valores numéricos válidos.")
    continue

  #loop do usuario
  continuar_leitura = True
  while True:
    opcao = input("Fazer nova leitura? s/n: ").strip().lower()
    if opcao == 'n':
      continuar_leitura = False
      break
    elif opcao == 's':
      break
    else:
      print('Opção inválida! Digite "s" para sim ou "n" para não.')

  if not continuar_leitura:
    print("Programa encerrado com sucesso!")
    break
