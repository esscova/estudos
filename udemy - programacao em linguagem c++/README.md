# Aprendendo programação básica e avançada com Linguagem C++

Exercícios do curso [Aprendendo programação básica e avançada com linguagem C++](https://www.udemy.com/course/cmaismaisbasico), ministrada pelo professor [Marcos Pacheco](https://linkedin.com/in/professor-marcos-pacheco/).

## Descrição
Curso completo de C++, desenvolvido para ensinar desde os fundamentos até conceitos avançados, com explicações detalhadas, centenas de exercícios práticos e suporte direto do instrutor. Abrange configuração do ambiente de desenvolvimento, compilação, variáveis, tipos de dados, operadores, estruturas condicionais e de repetição, funções, bibliotecas, ponteiros, referências, gerenciamento de memória, estruturas de dados e Programação Orientada a Objetos (POO), incluindo classes, objetos, encapsulamento, construtores, destrutores e herança. O objetivo é construir uma base sólida em C++ e desenvolver o raciocínio lógico e a capacidade de programar com autonomia.

## Exercícios

<details>

<summary> SEÇÃO 01 - Primeira lista de Exercícios</summary>

01) Desenvolva um programa que escreve na tela a frase: `Vou aprender a programar na
Linguagem C++`
02) Altere o programa do exercício 01) para que cada palavra da frase Vou aprender a 
programar na Linguagem C++ apareça em linhas diferentes da seguinte forma:
    ```
    Vou
    aprender
    a
    programar
    na
    Linguagem C++
    ```
    Obs: 
    - Use primeiramente comando std::endl para quebra de linha(pular uma linha – ENTER)
    - Depois substitua o comando std::endl pelo caractere de escape nova linha \n – New Line

03) Modifique a cor da fonte exibida no terminal de saída para uma cor de sua preferência, utilizando os recursos ou comandos suportados pelo seu sistema operacional (Windows ou Linux).

</details>

<details>

<summary>SEÇÃO 02 - VARIÁVEIS</summary>

### Tema 1: Tipos de variáveis

01) Declare uma variável de cada tipo: `int`, `float`, `double`, `char` e `bool`, todas inicializadas. Para cada uma, exiba o valor, o tamanho em bytes (`sizeof`) e o endereço de memória. Dica: para `char` e `bool`, o endereço precisa do cast `(void *)`, como no exemplo da aula.

02) Atribua a uma variável `bool` os valores `2`, `-5`, `0.0`, `0.1` e `'\0'`. Antes de executar, escreva o resultado esperado para cada um. Depois compare com a saída real e explique as diferenças.

03) Declare um `float` e um `double` com o valor `3.14159265358979323846`. Exiba os dois com `std::setprecision(20)`. Os valores são iguais? Explique.

04) Declare um `float` e um `double` com o valor `0.1`. Exiba os dois com `std::setprecision(20)`. O valor impresso é exatamente `0.1`? Explique por quê.

05) Declare `char c = '3';`. Exiba `c` como caractere e como número (`static_cast<int>(c)`). Explique por que o número não é 3.

06) Atribua `45.99` a uma variável `int` e exiba o resultado. Atribua `'A'` a uma variável `int` e `65` a uma variável `char`, exibindo ambas. Explique o que acontece em cada conversão.

07) Declare variáveis dos tipos `short`, `int`, `long`, `long long` e `unsigned int`. Exiba o `sizeof` de cada uma e compare com o `int`.

### Tema 2: Criando e modificando variáveis

08) Declare e inicialize variáveis com dados seus: idade (`int`), altura em metros (`float`), inicial do nome (`char`) e se é maior de idade (`bool`). Exiba cada uma com um rótulo.

09) Declare uma variável `int` sem valor inicial, atribua um valor, exiba, atribua outro valor e exiba de novo. O que acontece com o valor antigo?

10) Declare `int a = 10;` e `int b = 25;`. Troque os valores entre elas usando uma terceira variável. Exiba os valores antes e depois da troca.

11) Declare uma variável `int` sem inicializar e exiba seu valor. Depois inicialize com `{}` e exiba novamente. O que você observou na primeira exibição?

12) Teste `int x{3.5};` e `int y = 3.5;`. Qual compila? Qual a diferença entre inicializar com `{}` e com `=`?

### Tema 3: Tabela Unicode

13) Usando `std::wcout` e escapes Unicode, exiba `á`, `ç`, `ã`, `ê` e `€`. Encontre os códigos na tabela do [symbl.cc](https://symbl.cc/pt/).

14) Declare `char c = 'ç';` e `wchar_t wc = L'ç';`. Exiba o `sizeof` de cada um e o resultado de `std::cout << c` e `std::wcout << wc`. Explique o que acontece com o `char`.

15) Escolha três símbolos na tabela do symbl.cc e guarde cada um em uma variável `wchar_t`. Exiba as três variáveis.

### Tema 4: Constantes

16) Declare `const int NUM_VIDAS = 10;` e exiba o valor. Tente alterá-lo depois da declaração, leia a mensagem de erro do compilador e explique por que a alteração é impedida.

17) Declare `const int NUM_VIDAS = 10;` e `int TotalDeVidas;`. Atribua `NUM_VIDAS` a `TotalDeVidas`, depois altere `TotalDeVidas` para outro valor e exiba os dois. Qual dos dois pode mudar?

18) Declare constantes dos tipos `double`, `char` e `bool`. Exiba o valor, o tamanho e o endereço de cada uma. Tente alterar cada uma e observe os erros.

### Desafio final

19) Crie a ficha de um equipamento com `const char CATEGORIA = 'A';`, `int NumComputadores = 25;`, `float Memoria = 8.0f;` (em GB), `double Custo = 3499.90;` e `bool bFuncionando = true;`. Exiba cada variável com rótulo, tamanho em bytes e endereço de memória. Use `std::setprecision` para o custo.

</details>

<details>

<summary> SEÇÃO 03 - ENTRADA DE DADOS E OPERADORES </summary>

### Tema 1: Entrada de dados com std::cin

01) Desenvolva um programa que pede dois números inteiros ao usuário, lê cada um com `std::cin` e exibe os dois na tela.

02) Desenvolva um programa que lê quatro números inteiros em uma única linha, com `std::cin >> Num1 >> Num2 >> Num3 >> Num4;`, e exibe a soma deles.

### Tema 2: Operadores aritméticos

03) Desenvolva um programa que lê dois números inteiros e exibe o resultado de soma, subtração, multiplicação e resto da divisão (`%`).

04) Desenvolva um programa que lê dois números reais (`float`) e exibe o resultado da divisão. Depois, faça o mesmo com dois números inteiros e compare os dois resultados.

### Tema 3: Cálculo de média

05) Desenvolva um programa que lê três números reais (`float`) e exibe a média deles.

06) Altere o programa do exercício 05 para usar números inteiros (`int`) e compare o resultado com o do exercício anterior, usando os mesmos valores.

### Tema 4: Operadores relacionais

07) Desenvolva um programa que lê dois números inteiros e exibe o resultado de cada um dos operadores `==`, `!=`, `>`, `<`, `>=` e `<=`, na mesma ordem.

08) Repita o exercício 07 com dois números iguais. Explique quais resultados mudaram.

### Tema 5: Operadores lógicos

09) Desenvolva um programa que lê um número real e exibe o resultado de `((Numero > 100) && (Numero != 0))` e de `((Numero == 100) || (Numero > 200)) && (Numero < 1000)`.

10) Execute o programa do exercício 09 com os valores `0`, `100`, `150` e `1000`. Para cada valor, escreva o resultado esperado antes de executar e compare com a saída.

### Tema 6: Formatação com printf

11) Desenvolva um programa que declara um `int`, um `float`, um `char` e uma `std::string`, e exibe os quatro com `std::printf`, usando `%d`, `%.2f`, `%c` e `%s`.

12) Altere o programa do exercício 11 para mostrar o `float` com `%.4f` e depois com `%.0f`. Explique o que mudou.

### Tema 7: Incremento e decremento

13) Desenvolva um programa com `int Num1{10}` e `int Num2{20}`. Antes de executar, escreva o valor de cada variável após as instruções `Num1 = Num2++;` e `Num1 = ++Num2;`. Depois, execute e confira.

14) Explique a diferença entre `x++` e `++x` usando o exemplo da aula 8: `Num1 = ++Num2 + Num1++;`.

</details>

<details>

<summary> SEÇÃO 04 - ESTRUTURAS CONDICIONAIS </summary>

### Tema 1: Estrutura switch / case

01) Desenvolva um programa que solicita ao usuário uma letra correspondente a uma operação de atendimento: `A` (comercial), `F` (financeiro), `S` (suporte técnico) ou `C` (cancelamento). Utilize `switch` para identificar a opção e exibir a descrição correspondente. Caso a letra seja inválida, exiba uma mensagem apropriada.

02) Desenvolva um programa que solicita ao usuário um número inteiro de 1 a 5, representando os dias úteis da semana. Utilize `switch` para exibir o dia correspondente. Caso o número esteja fora do intervalo, exiba uma mensagem de opção inválida.

03) Desenvolva uma calculadora simples que lê dois números reais e uma operação matemática (`+`, `-`, `*` ou `/`). Utilize `switch` para identificar a operação e exibir o resultado. Verifique também se o usuário tentou realizar uma divisão por zero.

### Tema 2: Operador ternário

04) Desenvolva um programa que solicita ao usuário uma nota de 0 a 10 e utiliza o operador ternário (`? :`) para verificar a situação do aluno: aprovado (nota maior ou igual a 7) ou reprovado (nota menor que 7). Exiba a nota e a situação do aluno.

### Tema 3: Estrutura if / else

05) Desenvolva um programa que simula um sistema simples de autenticação. Declare uma variável `std::string` contendo uma senha previamente definida, solicite ao usuário que informe a senha e compare os dois valores. Caso sejam iguais, exiba "Acesso permitido!". Caso contrário, exiba "Acesso negado!".

06) Desenvolva um programa que simula a decisão de realizar uma viagem, utilizando três variáveis booleanas (`bool`): `bTemDinheiro`, `bCarroPronto` e `bTemTempo`. Utilize `if`, `else if`, `else` e operadores lógicos para avaliar as seguintes condições:

    - Se houver dinheiro, carro pronto e tempo disponível, exiba "Viagem confirmada!".
    - Se não houver dinheiro, exiba "Viagem cancelada: dinheiro insuficiente!".
    - Se houver dinheiro, mas o carro não estiver pronto, exiba "Viagem adiada: carro indisponível!".
    - Se houver dinheiro e carro pronto, mas não houver tempo, exiba "Viagem adiada: tempo insuficiente!".

</details>

<details>

<summary> SEÇÃO 05 - ESTRUTURAS DE REPETIÇÃO</summary>

### Comando while

**01\) Contagem de 0 a 10**

Desenvolva um programa em C++ que utilize a estrutura de repetição `while` para exibir todos os números inteiros de 0 até 10, incluindo os dois extremos. Os números devem ser apresentados em sequência crescente.

**02\) Contagem de 0 a 50**

Desenvolva um programa em C++ que utilize a estrutura de repetição `while` para percorrer e exibir todos os números inteiros de 0 até 50, incluindo os dois extremos. A contagem deve ser realizada em ordem crescente.

**03\) Números pares de 0 a 50**

Desenvolva um programa em C++ que utilize a estrutura de repetição `while` para percorrer os números inteiros de 0 até 50 e exibir somente aqueles que são pares.

**04\) Números ímpares de 0 a 50**

Desenvolva um programa em C++ que utilize a estrutura de repetição `while` para percorrer os números inteiros de 0 até 50 e exibir somente aqueles que são ímpares.

### Comando do-while

**05\) Menu de compra de ingressos de cinema**

Desenvolva um programa em C++ que apresente um menu interativo para a compra de ingressos de cinema. O menu deverá disponibilizar três opções:

- Opção 1: Comprar ingresso de meia-entrada.
- Opção 2: Comprar ingresso de inteira.
- Opção 3: Sair do menu.

Após a escolha do usuário, o programa deverá apresentar uma mensagem correspondente à opção selecionada. Caso seja informada uma opção diferente das disponíveis, deverá exibir uma mensagem indicando que a escolha é inválida.

Utilize a estrutura de repetição `do-while` para manter o menu em execução enquanto o usuário não selecionar a opção 3.

### Comando for

**06\) Soma dos números de 1 a 100**

Desenvolva um programa em C++ que utilize a estrutura de repetição `for` para percorrer todos os números inteiros de 1 até 100. Durante a execução, o programa deverá acumular a soma de todos os números e, ao final, apresentar o resultado.

</details>