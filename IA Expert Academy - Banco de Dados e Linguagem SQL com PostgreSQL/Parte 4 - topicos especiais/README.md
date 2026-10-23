# Parte 4: Tópicos Especiais

Exercícios referente ao curso [Banco de Dados e Linguagem SQL com PostgreSQL](https://iaexpert.academy/cursos-online-assinatura/banco-de-dados-sql-postgresql/), de Jones Granatyr (IAExpert Academy).

## Scripts

| Exercício | Arquivo | Tema |
|---|---|---|
| 20 | `20_funcoes.sql` | Funções (CREATE FUNCTION) |
| 21 | `21_stored-procedures.sql` | Stored procedures (CREATE PROCEDURE, CALL) |
| 22 | `22_exercicios-triggers.sql` | Triggers (função de trigger, NEW/OLD, auditoria) |
| 23 | `23_dominios.sql` | Domínios (CREATE DOMAIN) |
| 24 | `24_usuarios-permissoes.sql` | Usuários e permissões (CREATE ROLE, GRANT) |

## Exercícios

<details>
<summary>20 - 24</summary>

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

### 22. Triggers
 
Até aqui, procedimentos eram executados com `CALL` e funções com `SELECT`, sempre por chamada explícita. Neste exercício, uma trigger (gatilho) vincula uma função a uma tabela e a executa automaticamente quando ocorre um evento, como a inserção ou a exclusão de registros. A função associada não recebe parâmetros e deve ter o tipo de retorno `trigger`. Dentro dela, `new` representa o registro novo e `old`, o registro antigo.
 
- 22.1. Exemplo guiado em aula: auditoria das inserções na tabela `bairro`.
    - 22.1.1. Crie a tabela `bairro_auditoria`, sem chave primária, com `idbairro` (inteiro, obrigatório) e `data_criacao` (data e hora, obrigatória).
    - 22.1.2. Crie a função `bairro_log`, sem parâmetros e com retorno do tipo `trigger`, que insere em `bairro_auditoria` o ID do bairro recém-inserido e a data e hora atuais.
    - 22.1.3. Crie a trigger `log_bairro_trigger` na tabela `bairro`, executada após cada inserção, linha a linha, chamando a função `bairro_log`.
    - 22.1.4. Teste inserindo três bairros com a procedure do exercício 21 (com nomes que ainda não existam na tabela) e confira os registros gerados em `bairro_auditoria`.
- 22.2. Crie a tabela `pedidos_apagados`, para guardar o histórico dos pedidos excluídos, sem chave primária e sem chaves estrangeiras, com:
    - `idpedido` (obrigatório)
    - `idcliente` (obrigatório)
    - `idtransportadora` (opcional)
    - `idvendedor` (obrigatório)
    - `data_pedido` (obrigatória)
    - `valor` (obrigatório)
    - `data_apagado`: data e hora da exclusão (obrigatória)
    Os campos que vêm de `pedido` devem ter o mesmo tipo do campo correspondente naquela tabela.
- 22.3. Faça uma trigger que, quando um pedido for apagado, copie todos os seus dados para a tabela `pedidos_apagados`.
    - 22.3.1. Crie a função `pedido_log`, sem parâmetros e com retorno do tipo `trigger`, que copia os dados do pedido apagado para `pedidos_apagados`, registrando também a data e hora da exclusão.
    - 22.3.2. Crie a trigger `log_pedido_trigger` na tabela `pedido`, executada a cada exclusão, linha a linha, chamando a função `pedido_log`.
    - 22.3.3. Teste localizando um pedido que não tenha itens em `pedido_produto`, apague-o e confira o registro em `pedidos_apagados`. Se nenhum pedido estiver nessa condição, insira um pedido de teste antes.

### 23. Domínios

Até aqui, cada coluna foi criada com um tipo de dado escolhido na hora (`varchar(50)`, `integer`, `float`, ...), e o mesmo tipo de informação acabou aparecendo com tamanhos diferentes em tabelas diferentes. Neste exercício, a base passa a usar domínios: tipos de dado definidos pelo usuário, que concentram essa escolha em um único lugar e padronizam os campos. Como as tabelas já existem e estão populadas, os domínios são aplicados por alteração de tabela, sem recriá-las. As chaves primárias mantêm o tipo atual (inteiro com sequence).

- 23.1. Exemplo guiado em aula: crie os domínios abaixo.
    - 23.1.1. Identificadores: `idcurto` (inteiro pequeno), `idmedio` (inteiro padrão) e `idlongo` (inteiro grande).
    - 23.1.2. Caracteres: `sigla` (3 caracteres fixos), `codigo` (até 10), `nome_curto` (até 15), `nome_medio` (até 50) e `nome_longo` (até 70).
    - 23.1.3. Data e hora: `data` (somente data), `hora` (somente hora) e `data_hora` (data e hora).
    - 23.1.4. Numéricos: `moeda` (até 12 dígitos, 2 decimais), `float_curto` (6 dígitos, 2 decimais), `float_medio` (10 dígitos, 2 decimais) e `float_longo` (15 dígitos, 2 decimais).

- 23.2. Exemplo guiado em aula: aplique um domínio na tabela `bairro`.
    - 23.2.1. Altere o tipo da coluna `nome` para o domínio `nome_medio`.
    - 23.2.2. Caso o banco recuse a alteração por dependência de uma view, remova a view e repita a alteração.

- 23.3. Crie os domínios complementares usados na solução.
    - 23.3.1. `documento`: até 15 caracteres (CPF, RG, carteira de motorista etc.).
    - 23.3.2. `tipo`: 1 caractere fixo (ex.: gênero M ou F).
    - 23.3.3. `texto`: texto livre, sem limite de tamanho.
    - 23.3.4. `quantidade`: inteiro pequeno.

- 23.4. Percorra as tabelas abaixo e associe cada campo ao domínio mais adequado, com exceção das chaves primárias. Remova as views que impedirem as alterações.
    - 23.4.1. `bairro_auditoria`
    - 23.4.2. `cliente`
    - 23.4.3. `complemento`
    - 23.4.4. `fornecedor`
    - 23.4.5. `municipio`
    - 23.4.6. `nacionalidade`
    - 23.4.7. `pedido` (por ser tabela de movimentação, o identificador deve comportar mais registros)
    - 23.4.8. `pedido_produto`
    - 23.4.9. `pedidos_apagados`
    - 23.4.10. `produto`
    - 23.4.11. `profissao`
    - 23.4.12. `transportadora`
    - 23.4.13. `uf`
    - 23.4.14. `vendedor`

- 23.5. Recrie as views removidas durante as alterações, a partir dos scripts do exercício 16 e da view `cliente_profissao` da aula, e confira os resultados.

### 24. Usuários e permissões

Até aqui, todas as operações foram feitas com o usuário administrador (`postgres`), dono de todas as tabelas. Neste exercício, a base passa a ter papéis (roles), cada um com suas permissões, e usuários vinculados a esses papéis, de modo que cada pessoa acesse somente o que o seu cargo exige. Um papel nasce sem nenhuma permissão: tudo o que ele puder fazer precisa ser concedido explicitamente.

- 24.1. Exemplo guiado em aula: papéis `gerente` e `estagiario`.
    - 24.1.1. Crie os papéis `gerente` e `estagiario`.
    - 24.1.2. Conceda ao `gerente` as permissões de consultar, inserir, atualizar e excluir registros nas tabelas da base, com permissão de repassá-las a outros papéis.
    - 24.1.3. Conceda ao `gerente` acesso às sequences do schema `public`, necessário para inserir em tabelas com autoincremento.
    - 24.1.4. Conceda ao `estagiario` permissão somente de consulta nas views `cliente_dados` e `dados_pedido`.
    - 24.1.5. Crie o usuário `maria` (senha `123`) associado ao papel `gerente` e o usuário `pedro` (senha `321`) associado ao papel `estagiario`.
    - 24.1.6. Conectado como `maria`, teste a consulta, a inserção e a exclusão de registros na tabela `cliente` e a consulta à view `cliente_dados`.
    - 24.1.7. Conectado como `pedro`, teste a consulta às tabelas `cliente` e `bairro`, a inserção em `bairro` e a consulta às views `cliente_dados`, `dados_pedido` e `produto_fornecedor`.

- 24.2. Crie o papel de atendente.
    - 24.2.1. Crie um novo papel chamado `atendente`.
    - 24.2.2. Defina somente as permissões para o novo papel poder selecionar e incluir novos pedidos (tabelas `pedido` e `pedido_produto`). O restante do acesso deve estar bloqueado.
    - 24.2.3. Crie um novo usuário associado ao novo papel.
    - 24.2.4. Realize testes para verificar se as permissões foram aplicadas corretamente.


</details>