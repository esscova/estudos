# Parte 4: Tópicos Especiais

Exercícios referente ao curso [Banco de Dados e Linguagem SQL com PostgreSQL](https://iaexpert.academy/cursos-online-assinatura/banco-de-dados-sql-postgresql/), de Jones Granatyr (IAExpert Academy).

## Scripts

| Exercício | Arquivo | Tema |
|---|---|---|
| 20 | `20_funcoes.sql` | Funções (CREATE FUNCTION) |
| 21 | `21_stored-procedures.sql` | Stored procedures (CREATE PROCEDURE, CALL) |

## Exercícios

<details>
<summary>20 ...</summary>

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

### 21. Stored procedures

Até aqui, para executar uma rotina armazenada no banco foi usada uma função, chamada dentro de um `SELECT`. Neste exercício, as rotinas passam a ser stored procedures (procedimentos armazenados): blocos de comandos com nome, que recebem parâmetros e são executados por uma chamada própria, sem precisar de `SELECT`. Servem para encapsular operações de escrita (inserir, atualizar, excluir) em um único comando reutilizável.

- 21.1. Exemplo guiado em aula: criar uma procedure de inserção na tabela `bairro`.
    - 21.1.1. Crie uma stored procedure chamada `insere_bairro`, que receba como parâmetro o nome do bairro (até 30 caracteres) e insira um novo bairro na tabela. O ID não deve ser informado, pois é gerado pela sequence.
    - 21.1.2. Execute a procedure informando o nome "Teste procedure".
    - 21.1.3. Consulte a tabela `bairro` e confira se o registro foi inserido com o ID gerado.

- 21.2. Crie uma stored procedure que receba como parâmetro o ID do produto e o percentual de aumento, e reajuste o preço somente deste produto de acordo com o valor passado como parâmetro.
    - 21.2.1. Execute a procedure para um produto, informando um percentual de aumento.
    - 21.2.2. Consulte a tabela `produto` e confira se somente o produto informado foi reajustado.

- 21.3. Crie uma stored procedure que receba como parâmetro o ID do produto e exclua da base de dados somente o produto com o ID correspondente.
    - 21.3.1. Execute a procedure para um produto de teste.
    - 21.3.2. Consulte a tabela `produto` e confira se somente o produto informado foi excluído.

</details>