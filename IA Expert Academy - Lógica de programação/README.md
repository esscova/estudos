# Lógica de Programação

Exercícios e scripts do curso [Lógica de Programação](https://iaexpert.academy/cursos-online-assinatura/logica-de-programacao-o-guia-completo/) ministrado pelo professor Jones Granatyr (IA Expert Academy).


## 1. Entrada, Processamento e Saída

1. **Conversão de temperatura (Celsius para Fahrenheit):** Ler uma temperatura em graus Celsius e apresentá-la convertida em graus Fahrenheit. Utilize a fórmula de conversão:
$$F = \frac{9 \cdot C + 160}{5}$$


em que $F$ é a temperatura em Fahrenheit e $C$ é a temperatura em graus Celsius.
2. **Volume de uma caixa retangular:** Ler os valores de comprimento, largura e altura e apresentar o volume da caixa retangular. Utilize a fórmula:
$$\text{VOLUME} = \text{COMPRIMENTO} \cdot \text{LARGURA} \cdot \text{ALTURA}$$


3. **Área de um triângulo:** Ler a base e a altura de um triângulo, calcular e apresentar o valor da área. Utilize a fórmula:
$$\text{ÁREA} = \frac{\text{BASE} \cdot \text{ALTURA}}{2}$$


4. **Consórcio:** Ler o número total de prestações, a quantidade total de prestações pagas e o valor de cada prestação. Calcular e exibir na tela o total pago pelo consorciado e o saldo devedor.
5. **Consumo de combustível em viagem:** Calcular a quantidade de litros de combustível gasta em uma viagem, considerando um automóvel que faz $12\text{ km/L}$. O usuário deve informar o tempo gasto na viagem e a velocidade média.
* **Distância percorrida:**
$$\text{DISTÂNCIA} = \text{TEMPO} \cdot \text{VELOCIDADE}$$


* **Litros utilizados:**
$$\text{LITROS\_USADOS} = \frac{\text{DISTÂNCIA}}{12}$$


* **Saída esperada:** Apresentar a velocidade média, o tempo gasto na viagem, a distância percorrida e a quantidade de litros utilizada.

## 2. Estruturas Condicionais

1. Ler um número inteiro e informar se ele é positivo ou negativo (considere zero como positivo).
2. Ler dois números inteiros e informar qual deles é o maior. Se os números forem iguais, mostrar esta informação na tela.
3. Ler a idade do usuário e classificá-lo em:
* **Criança:** 0 a 12 anos
* **Adolescente:** 13 a 17 anos
* **Adulto:** acima de 18 anos


*(Se o usuário digitar um número negativo, mostrar a mensagem de que a idade é inválida.)*
4. Ler dois números reais e uma operação, e imprimir o resultado de acordo com a operação escolhida pelo usuário: adição, subtração, multiplicação e divisão. Caso seja informada uma operação inválida, mostrar na tela.
5. Ler um número inteiro e apresentar as seguintes mensagens:
* *"O valor está na faixa permitida"*, caso o valor esteja entre 1 e 9.
* *"O valor está fora da faixa permitida"*, caso o valor seja menor que 1 ou maior que 9.


6. Ler uma variável do tipo `char` e mostrar na tela se a letra digitada é uma vogal ou uma consoante.
7. Ler dois números reais e uma operação, e imprimir o resultado de acordo com a operação escolhida pelo usuário: adição (`a`), subtração (`s`), multiplicação (`m`) ou divisão (`d`). Caso seja informada uma operação inválida, mostrar na tela.

## 3. Estruturas de Repetição

### Enquanto (`while`)

1. **(Contador)** Apresentar o quadrado dos números inteiros de 15 a 200.
2. **(Acumulador)** Apresentar o total da soma obtida dos cem primeiros números inteiros ($1 + 2 + 3 + 4 + 5 + 6 + 7 + \dots + 97 + 98 + 99 + 100$).
3. **(Contador)** Escrever um algoritmo que lê 5 valores para a variável `A`, um de cada vez, e conta quantos destes valores são negativos. Após a leitura, o programa deve mostrar a quantidade de números negativos.
4. **(Validador)** Ler duas notas e informar a média. Se o valor digitado for menor do que 0 (zero) ou maior do que 10 (dez), o usuário deve digitar a nota novamente.
5. **(Usuário)** Ler os valores de comprimento, largura e altura e apresentar o valor do volume de uma caixa retangular. Utilize para o cálculo a fórmula:
$$\text{VOLUME} = \text{COMPRIMENTO} \cdot \text{LARGURA} \cdot \text{ALTURA}$$


Ao final do cálculo, perguntar ao usuário se deseja continuar o programa fazendo nova leitura.

### Para (`for`)

6. **(Contador)** Apresentar o quadrado dos números inteiros de 15 a 200.
7. **(Acumulador)** Apresentar o total da soma obtida dos cem primeiros números inteiros ($1 + 2 + 3 + 4 + 5 + 6 + 7 + \dots + 97 + 98 + 99 + 100$).
8. **(Contador)** Escrever um algoritmo que lê 5 valores para a variável `A`, um de cada vez, e conta quantos destes valores são negativos. Após a leitura, o programa deve mostrar a quantidade de números negativos.

## 4. Vetores

1. Ler um vetor `A` de 10 elementos inteiros e um valor individual `X`. A seguir, imprimir os índices do vetor `A` em que aparece um valor igual a `X`.
2. Ler um vetor `A` de 10 elementos inteiros e um valor individual `X`. A seguir, imprimir *"Achei"* se o valor `X` existir em `A` e *"Não achei"* caso contrário.
3. Ler um vetor `A` com 10 elementos do tipo real. Construir um vetor `B` de mesmo tipo, sendo que cada elemento do vetor `B` deve ser o cubo de cada elemento correspondente do vetor `A`. Apresentar no final os dois vetores.
4. Ler um vetor de 10 elementos e apresentar:
* O somatório de todos os valores.
* A média de todos os valores.
* A quantidade de números negativos.


5. Ler os vetores `nomes` e `notas`, nos quais devem ser informados os nomes dos alunos e as notas, respectivamente em cada vetor. Ao final, mostrar o nome do aluno e sua nota.

## 5. Matrizes

1. Ler uma matriz de inteiros $3 \times 3$. Após, ler um valor individual e mostrar quantas vezes o número digitado aparece na matriz.
2. Ler uma matriz $4 \times 4$ e apresentar:
* O somatório da segunda linha da matriz.
* O somatório da segunda coluna da matriz.
* O somatório de todos os elementos da matriz.


3. Ler duas matrizes `A` e `B` com dimensão $3 \times 3$. Criar uma nova matriz `C` de mesma dimensão que seja a soma de `A + B`. No final, imprimir a matriz `C`.

## 6. Funções Simples

1. Criar uma função que imprima na tela a palavra *"Programação"* 10 vezes.
2. Ler uma temperatura em graus Celsius e apresentá-la convertida em graus Fahrenheit. Utilize a fórmula de conversão:
$$F = \frac{9 \cdot C + 160}{5}$$


em que $F$ é a temperatura em Fahrenheit e $C$ é a temperatura em graus Celsius.
* Função para ler os valores.
* Função para fazer o cálculo.
* Função para mostrar o resultado.


3. Calcular a quantidade de litros de combustível gasta em uma viagem, considerando um automóvel que faz $12\text{ km/L}$. O usuário deve informar o tempo gasto na viagem e a velocidade média.
* **Distância percorrida:**
$$\text{DISTÂNCIA} = \text{TEMPO} \cdot \text{VELOCIDADE}$$


* **Litros utilizados:**
$$\text{LITROS\_USADOS} = \frac{\text{DISTÂNCIA}}{12}$$


* **Saída esperada:** Apresentar a velocidade média, o tempo gasto na viagem, a distância percorrida e a quantidade de litros utilizada.
* **Estrutura de funções:**
* Função para ler os valores.
* Função para calcular a distância.
* Função para calcular a quantidade de litros.
* Função para apresentar o resultado.



## 7. Funções com Parâmetros

1. Ler os valores de comprimento, largura e altura e apresentar o valor do volume de uma caixa retangular. Utilize para o cálculo a fórmula:
$$\text{VOLUME} = \text{COMPRIMENTO} \cdot \text{LARGURA} \cdot \text{ALTURA}$$


* Função para ler os valores (não recebe parâmetro).
* Função para efetuar o cálculo do volume, recebendo como parâmetro o comprimento, a largura e a altura.
* Função para apresentar o resultado (recebe o resultado).


2. Ler um número inteiro e informe se ele é positivo ou negativo.
* Função para ler o número inteiro (recebe uma mensagem).
* Função para apresentar se é positivo ou negativo, recebendo como parâmetro o número lido.


3. Ler a idade do usuário e classifique-o em:
* **Criança:** 0 a 12 anos
* **Adolescente:** 13 a 17 anos
* **Adulto:** acima de 18 anos


*(Mostrar mensagem se o número for negativo.)*
* Função para ler a idade (recebe uma mensagem como parâmetro).
* Função para mostrar na tela a faixa etária, recebendo como parâmetro a idade da pessoa.

## 8. Funções com Retorno

1. Criar um programa que leia três valores e calcule a média aritmética dos valores lidos.
* Função para ler valores (não recebe parâmetro e retorna o valor lido).
* Função para calcular a média (recebe como parâmetro os três valores e retorna o resultado).
* Função para mostrar o resultado (recebe como parâmetro o valor da média e imprime o valor, não retorna nada).


2. Ler um número inteiro, informar e retornar se ele é positivo.
* Função para ler o valor (não recebe parâmetro e retorna o valor lido).
* Função para verificar se é positivo (recebe como parâmetro o valor lido e retorna verdadeiro se for positivo ou falso se for negativo).


3. Calcular a quantidade de litros de combustível gasta em uma viagem, considerando um automóvel que faz $12\text{ km/L}$. O usuário deve informar o tempo gasto na viagem e a velocidade média.
* **Distância percorrida:**
$$\text{DISTÂNCIA} = \text{TEMPO} \cdot \text{VELOCIDADE}$$


* **Litros utilizados:**
$$\text{LITROS\_USADOS} = \frac{\text{DISTÂNCIA}}{12}$$


* **Saída esperada:** Apresentar a velocidade média, o tempo gasto na viagem, a distância percorrida e a quantidade de litros utilizada.
* **Estrutura de funções:**
* Função para ler os valores (recebe como parâmetro uma mensagem para ser exibida e retorna o valor lido).
* Função para calcular a distância (recebe como parâmetro o tempo e a velocidade e retorna a distância).
* Função para calcular a quantidade de litros (recebe como parâmetro a distância e retorna os litros).
* Função para apresentar o resultado (recebe como parâmetro os valores e mostra a mensagem — não possui retorno).