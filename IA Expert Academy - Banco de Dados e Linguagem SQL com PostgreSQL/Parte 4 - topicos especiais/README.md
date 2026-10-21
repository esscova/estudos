# Parte 4: Tópicos Especiais

Exercícios referente ao curso [Banco de Dados e Linguagem SQL com PostgreSQL](https://iaexpert.academy/cursos-online-assinatura/banco-de-dados-sql-postgresql/), de Jones Granatyr (IAExpert Academy).

## Scripts

| Exercício | Arquivo | Tema |
|---|---|---|
| 20 | `20_funcoes.sql` | Funções (CREATE FUNCTION) |

## Exercícios

<details>
<summary>20</summary>

### 20. Funções

Até aqui, toda lógica de formatação ou de busca precisava ser repetida em cada consulta. Neste exercício, parte dessa lógica passa a ficar guardada no banco, em funções que recebem parâmetros e devolvem um valor, de forma parecida com as funções das linguagens de programação. Depois de criada, a função é chamada dentro de um `SELECT`, evitando repetir o mesmo código.

- 20.1. Exemplo guiado em aula: criar a função `formata_moeda`.
    - 20.1.1. Consulte o valor dos pedidos concatenado com o símbolo "R$" e arredondado para duas casas decimais.
    - 20.1.2. Crie a função `formata_moeda`, que recebe um valor do tipo `numeric` e retorna o texto formatado, com até 20 caracteres.
    - 20.1.3. Teste a função consultando o valor original e o valor formatado dos pedidos.
    - 20.1.4. Repita o teste com a tabela `produto`.

- 20.2. Exemplo guiado em aula: criar a função `get_nome_by_id`.
    - 20.2.1. Crie a função `get_nome_by_id`, que recebe o ID de um cliente (parâmetro com nome diferente do campo da tabela) e retorna o nome do cliente, com até 50 caracteres. A função deve guardar o nome encontrado em uma variável antes de devolvê-lo.
    - 20.2.2. Teste a função consultando a data, o valor, o ID do cliente e o nome do cliente dos pedidos, sem usar `JOIN`.

- 20.3. Crie uma função que receba como parâmetro o ID do pedido e retorne o valor total deste pedido.

- 20.4. Crie uma função chamada "maior", que quando executada retorne o pedido com o maior valor.

</details>