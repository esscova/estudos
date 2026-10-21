# Parte 2: Tópicos Avançados

Notas de estudo referentes ao curso [Banco de Dados e Linguagem SQL com PostgreSQL](https://iaexpert.academy/cursos-online-assinatura/banco-de-dados-sql-postgresql/), de Jones Granatyr (IAExpert Academy).

Continuação da [parte 1](../Parte%201%20-%20fundamentos/readme.md), com a numeração dos exercícios mantida. Os scripts seguem a ordem das aulas e usam o mesmo estudo de caso `pedido`. Cada exercício é documentado como comentário dentro do arquivo `.sql` correspondente, com o enunciado resumido antes do código.

Ambiente utilizado: `Banco de Dados/ambientes/postgres/`.

## Scripts

| Exercício | Arquivo | Tema |
|---|---|---|
| 17 | `17_criacao-sequences.sql` | Sequences e autoincremento |
| 18 | `18_valores-default.sql` | Valores default (DEFAULT) |
| 19 | `19_indices.sql` | Índices (CREATE INDEX) |

## Exercícios

<details>
<summary>17 - 19</summary>

### 17. Sequences e autoincremento

Até aqui, o valor do ID foi informado manualmente em cada inserção. Neste exercício, o banco passa a gerar o próximo ID sozinho, por meio de uma sequence (objeto contador) associada à coluna de identificação de cada tabela. Como as tabelas do estudo de caso já existem e estão populadas, a sequence de cada uma deve começar no valor seguinte ao maior ID já cadastrado, para não colidir com os registros existentes.

- 17.1. Exemplo guiado em aula: configurar o autoincremento da tabela `bairro`.
    - 17.1.1. Consulte o próximo ID livre da tabela (maior ID existente mais um).
    - 17.1.2. Crie uma sequence para a tabela, com valor inicial igual ao ID livre encontrado.
    - 17.1.3. Defina a sequence como valor padrão da coluna de ID da tabela.
    - 17.1.4. Vincule a sequence à coluna de ID, para que seja removida automaticamente caso a coluna ou a tabela seja apagada.
    - 17.1.5. Teste inserindo dois bairros sem informar o ID e confira os valores gerados.

- 17.2. Repita o procedimento do item 17.1 para as demais tabelas da base e, ao final, consulte o catálogo do banco para confirmar que a coluna de ID de cada tabela passou a ter a sequence como valor padrão.
    - 17.2.1. `cliente`
    - 17.2.2. `complemento`
    - 17.2.3. `fornecedor`
    - 17.2.4. `municipio`
    - 17.2.5. `nacionalidade`
    - 17.2.6. `pedido`
    - 17.2.7. `produto`
    - 17.2.8. `profissao`
    - 17.2.9. `transportadora`
    - 17.2.10. `uf`
    - 17.2.11. `vendedor`

- 17.3. Verifique se a tabela `pedido_produto` precisa de sequence.

### 18. Valores default

Até aqui, todo campo não informado em um `INSERT` ficava `NULL`, ou a inserção falhava quando o campo era obrigatório. Neste exercício, algumas colunas passam a ter um valor padrão (default), usado automaticamente quando o campo não é informado na inserção. Como as tabelas já existem e estão populadas, o default é definido por alteração de tabela, sem recriá-las.

- 18.1. Exemplo guiado em aula: configurar valores default na tabela `pedido`.
    - 18.1.1. Defina a data atual como valor default de `data_pedido`.
    - 18.1.2. Defina o valor 0 como default de `valor`.
    - 18.1.3. Teste inserindo um pedido informando somente o cliente e o vendedor, e confira os valores gerados.
    - 18.1.4. Teste inserindo um pedido informando todos os campos, e confira que os valores informados prevalecem sobre os defaults.

- 18.2. Adicione valores default na tabela `pedido_produto`.
    - 18.2.1. `quantidade` com o valor 1.
    - 18.2.2. `valor_unitario` com o valor 0.
    - 18.2.3. Teste inserindo um item informando somente o pedido e o produto, e outro informando também a quantidade e o valor unitário.

- 18.3. Adicione valor default na tabela `produto`.
    - 18.3.1. `valor` com o valor 0.
    - 18.3.2. Teste inserindo um produto sem informar o valor, e outro informando o valor.

### 19. Índices

Até aqui, toda consulta com `WHERE` ou `ORDER BY` percorria a tabela inteira. Neste exercício, algumas colunas passam a ter um índice, estrutura auxiliar mantida pelo banco que acelera a busca e a ordenação pelos valores daquela coluna. Como as tabelas já existem e estão populadas, os índices são criados por comando próprio, sem recriar as tabelas.

- 19.1. Exemplo guiado em aula: criar um índice na tabela `cliente`.
    - 19.1.1. Crie um índice para o campo `nome` da tabela `cliente`.

- 19.2. Adicione índices nas seguintes tabelas e campos.
    - 19.2.1. `pedido`: `data_pedido`.
    - 19.2.2. `produto`: `nome`.

</details>