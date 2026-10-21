# Parte 1: Fundamentos de Banco de Dados e SQL

Notas de estudo referentes ao curso [Banco de Dados e Linguagem SQL com PostgreSQL](https://iaexpert.academy/cursos-online-assinatura/banco-de-dados-sql-postgresql/), de Jones Granatyr (IAExpert Academy).

Os scripts são organizados por tema, seguindo a ordem das aulas. Cada exercício é documentado como comentário dentro do arquivo `.sql` correspondente, com o enunciado resumido antes do código.

Ambiente utilizado: `Banco de Dados/ambientes/postgres/`.

## Scripts

| Exercício | Arquivo | Tema |
|---|---|---|
| **Bloco A: Fundamentos** | | |
| 01 | `01_criacao-bd.sql` | Criação do banco de dados |
| 02 | `02_criacao-tabela-cliente.sql` | Criação da tabela cliente |
| 03 | `03_insercao-tabela-cliente.sql` | Inserção de dados |
| 04 | `04_consultas-simples.sql` | Consultas simples (SELECT, WHERE, LIKE, BETWEEN, ORDER BY) |
| 05 | `05_update-delete.sql` | UPDATE, DELETE |
| **Bloco B: Modelagem do estudo de caso** | | |
| 06 | `06_criacao-tabelas-auxiliares.sql` | Criação de tabelas auxiliares (profissao, nacionalidade, complemento, bairro, municipio, uf) |
| 07 | `07_normalizar-tabela-clientes.sql` | Exclusão, Alteração e Chaves Estrangeiras |
| 08 | `08_criacao-tabelas-comerciais.sql` | Criação de fornecedor, vendedor, transportadora e produto |
| 09 | `09_criacao-tabela-pedido.sql` | Criação da tabela pedido e inserção dos pedidos |
| 10 | `10_criacao-tabela-pedido_produto.sql` | Criação da tabela pedido_produto e inserção dos itens |
| **Bloco C: Consultas** | | |
| 11 | `11_exercicios-consultas-pedidos.sql` | Consultas simples envolvendo pedido, produto, vendedor, cliente, transportadora e município |
| 12 | `12_exercicios-funcoes-agregadas.sql` | Funções agregadas e agrupamento (AVG, COUNT, SUM, MAX, MIN, GROUP BY, HAVING) |
| 13 | `13_exercicios-joins.sql` | Joins (INNER, LEFT/RIGHT OUTER) |
| 14 | `14_exercicios-comandos-adicionais.sql` | Funções de data, texto e expressões condicionais (EXTRACT, SUBSTRING, UPPER, COALESCE, CASE) |
| 15 | `15_exercicios-subconsultas.sql` | Subconsultas |
| 16 | `16_exercicios-views.sql` | Views |

## Exercícios

<details>
<summary>Bloco A: Fundamentos (01 - 05)</summary>

### 01. Criar um banco de dados chamado `pedido`.

### 02. Criar tabela `cliente`

Crie a tabela `cliente` para armazenar os dados dos clientes, com os seguintes atributos:

- `idcliente`: identificador único, chave primária, sem autoincremento (inserção manual do ID)
- `nome`: obrigatório, até 50 caracteres, tamanho variável
- `cpf`: 11 caracteres fixos
- `rg`: até 15 caracteres
- `data_nascimento`: data
- `genero`: 1 caractere fixo
- `profissao`: até 30 caracteres
- `nacionalidade`: até 30 caracteres
- `logradouro`, `numero`, `complemento`, `bairro`, `municipio`, `uf`: dados de endereço, até 30 caracteres (`numero` até 10)
- `observacoes`: texto livre, sem limite de tamanho

### 03. Popular a tabela `cliente`

Insira os 15 clientes abaixo na tabela `cliente`. Campos em branco representam dados não informados (`NULL`).

| IdCliente | Nome | CPF | RG | Data Nasc. | Gênero | Profissão | Nacionalidade | Logradouro | Número | Complemento | Bairro | Município | UF |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | Manoel | 88828383821 | 32323 | 10/10/2001 | M | Estudante | Brasileira | Rua Joaquim Nabuco | 23 | Casa | Cidade Nova | União | SC |
| 2 | Geraldo | 12343299291 | 56565 | 04/01/1987 | M | Engenheiro | Brasileira | Rua das Limas | 200 | Ap. | Centro | P. União | SC |
| 3 | Carlos | 87732323227 | 55463 | 01/10/1967 | M | Pedreiro | Brasileira | Rua das Laranjeiras | 300 | Apart. | Cto. | Canoinhas | SC |
| 4 | Adriana | 12321222122 | 98777 | 10/09/1989 | F | Jornalista | Brasileira | Rua das Limas | 240 | | São Pedro | Porto Vitória | PR |
| 5 | Amanda | 99928238828 | 28382 | 04/03/1991 | F | Jorn. | Italiana | Av. Central | 100 | | São Pedro | General Carneiro | SC |
| 6 | Ângelo | 99928218 | 12323 | 01/01/2000 | | Professor | Brasileiro | Av. Beira Mar | 300 | | Ctr. | São Paulo | SP |
| 7 | Anderson | | | | M | Prof. | Italiano | Av. Brasil | 100 | Apartamento | Santa Rosa | Rio de Janeiro | SP |
| 8 | Camila | 9998228828 | | 10/10/2001 | F | Professora | Norte americana | Rua Central | 4333 | | Centro | Uberlância | MG |
| 9 | Cristiano | | | | M | Estudante | Alemã | Rua do Centro | 877 | Casa | Centro | Porto Alegre | RS |
| 10 | Fabrício | 8828282828 | 32323 | | | | Brasileiro | | | | | PU | SC |
| 11 | Fernanda | | | | | | Brasileira | | | | | Porto União | SC |
| 12 | Gilmar | 88881818181 | 888 | 10/02/2000 | M | Estud. | Brasileira | Rua das Laranjeiras | 200 | | C. Nova | Canoinhas | SC |
| 13 | Diego | 1010191919 | 111939 | | M | Professor | Alemão | Rua Central | 455 | Casa | Cidade N. | São Paulo | SP |
| 14 | Jeferson | | | 01/07/1983 | M | | Brasileiro | | | | | União da Vitória | PR |
| 15 | Jessica | | | | F | Estudante | | | | | | União da Vitória | PR |

**Nota**: inconsistências e variações em dados são propositais, pois buscam simular erros reais de digitação de usuário.

### 04. Consultas simples

Faça consultas na tabela `cliente`.

- 4.1. O nome, o gênero e a profissão de todos os clientes, ordenado pelo nome em ordem decrescente
- 4.2. Os clientes que tenham a letra “R” no nome
- 4.3. Os clientes que o nome inicia com a letra “C”
- 4.4. Os clientes que o nome termina com a letra “A”
- 4.5. Os clientes que moram no bairro “Centro”
- 4.6. Os clientes que moram em complementos que iniciam com a letra “A”
- 4.7. Somente os clientes do sexo feminino
- 4.8. Os clientes que não informaram o CPF
- 4.9. O nome e a profissão dos clientes, ordenado em ordem crescente pelo nome da profissão
- 4.10. Os clientes de nacionalidade “Brasileira”
- 4.11. Os clientes que informaram o número da residência
- 4.12. Os clientes que moram em Santa Catarina
- 4.13. Os clientes que nasceram entre 01/01/2000 e 01/01/2002
- 4.14. O nome do cliente e o logradouro, número, complemento, bairro, município e UF concatenado de todos os clientes

### 05. Comandos UPDATE e DELETE

Pratique os comandos `UPDATE` e `DELETE` na tabela `cliente`.

- 5.1. Insira os dados abaixo na tabela de clientes. Campos em branco representam dados não informados (`NULL`).

    | IdCliente | Nome | CPF | RG | Data Nasc. | Gênero | Profissão | Nacionalidade | Logradouro | Número | Complemento | Bairro | Município | UF |
    |---|---|---|---|---|---|---|---|---|---|---|---|---|---|
    | 16 | Maicon | 12349596421 | 1234 | 10/10/1965 | F | Empresário | | | | | | Florianópolis | PR |
    | 17 | Getúlio | | 4631 | | F | Estudante | Brasileira | Rua Central | 343 | Apartamento | Centro | Curitiba | SC |
    | 18 | Sandra | | | | M | Professor | Italiana | | 12 | Bloco A | | | |

- 5.2. Altere os dados do cliente Maicon
    - 5.2.1. O CPF para 45390569432
    - 5.2.2. O gênero para M
    - 5.2.3. A nacionalidade para Brasileira
    - 5.2.4. O UF para SC

- 5.3. Altere os dados do cliente Getúlio
    - 5.3.1. A data de nascimento para 01/04/1978
    - 5.3.2. O gênero para M

- 5.4. Altere os dados da cliente Sandra
    - 5.4.1. O gênero para F
    - 5.4.2. A profissão para Professora
    - 5.4.3. O número para 123

- 5.5. Apague o cliente Maicon
- 5.6. Apague a cliente Sandra

</details>

<details>
<summary>Bloco B: Modelagem do estudo de caso (06 - 10)</summary>

### 06. Criar tabelas auxiliares

Crie as tabelas auxiliares abaixo, para armazenar de forma padronizada os atributos que hoje são texto livre em `cliente`, evitando duplicidade e inconsistência de dados (ex.: "Estudante"/"Estude", "Centro"/"CTO"/"CTR").

- 6.1. Crie a tabela `profissao`, com `idprofissao` (chave primária) e `nome` (até 30 caracteres, único). Insira as profissões já existentes na base de clientes: Estudante, Engenheiro, Pedreiro, Jornalista, Professor.
- 6.2. Crie a tabela `nacionalidade`, com a mesma estrutura de `profissao`. Insira as nacionalidades já existentes: Brasileira, Italiana, Norte-americana, Alemã.
- 6.3. Crie a tabela `complemento`, com a mesma estrutura. Insira: Casa, Apartamento.
- 6.4. Crie a tabela `bairro`, com a mesma estrutura. Insira: Cidade Nova, Centro, São Pedro, Santa Rosa.
- 6.5. Crie a tabela `uf`, com `iduf` (chave primária), `nome` (até 30 caracteres, único) e `sigla` (2 caracteres fixos, única). Insira as unidades de federação já existentes na base de clientes.
- 6.6. Crie a tabela `municipio`, com `idmunicipio` (chave primária), `nome` (até 30 caracteres, único) e `iduf` (obrigatório, chave estrangeira para `uf`). Insira os municípios já existentes na base de clientes.

### 07. Normalizar `cliente` via chaves estrangeiras

Para cada atributo abaixo, troque o campo de texto livre em `cliente` pelo id correspondente da tabela auxiliar criada no exercício 06, ligado por chave estrangeira.

- 7.1. Substitua `profissao` por `idprofissao`, referenciando `profissao`.
- 7.2. Substitua `nacionalidade` por `idnacionalidade`, referenciando `nacionalidade`.
- 7.3. Substitua `complemento` por `idcomplemento`, referenciando `complemento`.
- 7.4. Substitua `bairro` por `idbairro`, referenciando `bairro`.
- 7.5. Substitua `municipio` e `uf` por um único `idmunicipio`, referenciando `municipio` (que, por sua vez, referencia `uf`).

### 08. Criar tabelas `fornecedor`, `vendedor`, `transportadora` e `produto`

Crie e insira os dados nas tabelas abaixo, que fecham o cadastro comercial do estudo de caso `pedido`.

- 8.1. Crie a tabela `fornecedor`, com `idfornecedor` (chave primária) e `nome` (até 50 caracteres, único). Insira os fornecedores abaixo.

    | IdFornecedor | Nome |
    |---|---|
    | 1 | Cap. Computadores |
    | 2 | AA. Computadores |
    | 3 | BB Máquinas |

- 8.2. Crie a tabela `vendedor`, com `idvendedor` (chave primária) e `nome` (até 50 caracteres, único). Insira os vendedores abaixo.

    | IdVendedor | Nome |
    |---|---|
    | 1 | André |
    | 2 | Alisson |
    | 3 | José |
    | 4 | Ailton |
    | 5 | Maria |
    | 6 | Suelem |
    | 7 | Aline |
    | 8 | Silvana |

- 8.3. Crie a tabela `transportadora`, com `idtransportadora` (chave primária), `idmunicipio` (opcional, chave estrangeira para `municipio`), `nome` (até 50 caracteres, único), `logradouro` (até 50 caracteres, opcional) e `numero` (até 10 caracteres, opcional). Insira as transportadoras abaixo.

    | IdTransportadora | Nome | Município | Logradouro | Número |
    |---|---|---|---|---|
    | 1 | BS. Transportes | União da Vitória | Rua das Limas | 01 |
    | 2 | União Transportes | São Paulo | | |

- 8.4. Crie a tabela `produto`, com `idproduto` (chave primária), `idfornecedor` (obrigatório, chave estrangeira para `fornecedor`), `nome` (até 50 caracteres) e `valor` (obrigatório, numérico). Insira os produtos abaixo.

    | IdProduto | Fornecedor | Nome | Valor |
    |---|---|---|---|
    | 1 | Cap. Computadores | Microcomputador | 800 |
    | 2 | Cap. Computadores | Monitor | 500 |
    | 3 | AA. Computadores | Placa mãe | 200 |
    | 4 | AA. Computadores | HD | 150 |
    | 5 | AA. Computadores | Placa de vídeo | 200 |
    | 6 | BB Máquinas | Memória RAM | 100 |
    | 7 | Cap. Computadores | Gabinete | 35 |

### 09. Criar e popular tabela `pedido`

- 9.1. Crie a tabela `pedido`, para armazenar os pedidos feitos pelos clientes, com:
    - `idpedido` (chave primária, obrigatório)
    - `data_pedido` (obrigatória)
    - `valor` (obrigatório, numérico)
    - `idcliente` (obrigatório, chave estrangeira para `cliente`)
    - `idtransportadora` (opcional, chave estrangeira para `transportadora`)
    - `idvendedor` (obrigatório, chave estrangeira para `vendedor`)

- 9.2. Insira os pedidos abaixo.

    | IdPedido | Data do Pedido | Valor | Cliente | Transportadora | Vendedor |
    |---|---|---|---|---|---|
    | 1 | 01/04/2008 | 1300 | Manoel | BS. Transportes | André |
    | 2 | 01/04/2008 | 500 | Manoel | BS. Transportes | André |
    | 3 | 02/04/2008 | 300 | Fernanda | União Transportes | Maria |
    | 4 | 05/04/2008 | 1000 | Camila | BS. Transportes | Aline |
    | 5 | 06/04/2008 | 200 | Cristiano | União Transportes | Suelem |
    | 6 | 06/04/2008 | 1985 | Fabrício | BS. Transportes | Suelem |
    | 7 | 06/04/2008 | 800 | Carlos | BS. Transportes | Aline |
    | 8 | 06/04/2008 | 175 | Carlos | | Silvana |
    | 9 | 07/04/2008 | 1300 | Gilmar | | Silvana |
    | 10 | 10/04/2008 | 200 | Ângelo | BS. Transportes | Silvana |
    | 11 | 15/04/2008 | 300 | Jéssica | União Transportes | André |
    | 12 | 20/04/2008 | 500 | Jéssica | União Transportes | Maria |
    | 13 | 20/04/2008 | 350 | Cristiano | BS. Transportes | Aline |
    | 14 | 23/04/2008 | 300 | Geraldo | BS. Transportes | Maria |
    | 15 | 25/04/2008 | 200 | Fernanda | | Maria |

### 10. Criar e popular tabela `pedido_produto`

- 10.1. Crie a tabela `pedido_produto`, para armazenar os produtos de cada pedido, com:
    - `idpedido` (chave primária composta, chave estrangeira para `pedido`)
    - `idproduto` (chave primária composta, chave estrangeira para `produto`)
    - `quantidade` (obrigatória)
    - `valor_unitario` (obrigatório, numérico)

- 10.2. Insira os itens abaixo.

    | IdPedido | IdProduto | Quantidade | Valor Unitário |
    |---|---|---|---|
    | 1 | 1 | 1 | 800 |
    | 1 | 2 | 1 | 500 |
    | 2 | 2 | 1 | 500 |
    | 3 | 4 | 2 | 150 |
    | 4 | 1 | 1 | 800 |
    | 4 | 3 | 1 | 200 |
    | 5 | 3 | 1 | 200 |
    | 6 | 1 | 2 | 800 |
    | 6 | 7 | 1 | 35 |
    | 6 | 5 | 1 | 200 |
    | 6 | 4 | 1 | 150 |
    | 7 | 1 | 1 | 800 |
    | 8 | 7 | 5 | 35 |
    | 9 | 1 | 1 | 800 |
    | 9 | 2 | 1 | 500 |
    | 10 | 5 | 1 | 200 |
    | 11 | 5 | 1 | 200 |
    | 11 | 6 | 1 | 100 |
    | 12 | 2 | 1 | 500 |
    | 13 | 3 | 1 | 200 |
    | 13 | 4 | 1 | 150 |
    | 14 | 6 | 3 | 100 |
    | 15 | 3 | 1 | 200 |

</details>

<details>
<summary>Bloco C: Consultas (11 - 16)</summary>

### 11. Consultas simples com pedidos, produtos, vendedores e transportadoras

- 11.1. Somente o nome de todos os vendedores em ordem alfabética.
- 11.2. Os produtos que o preço seja maior que R$ 200,00, em ordem crescente pelo preço.
- 11.3. O nome do produto, o preço e o preço reajustado em 10%, ordenado pelo nome do produto.
- 11.4. Os municípios do Rio Grande do Sul.
- 11.5. Os pedidos feitos entre 10/04/2008 e 25/04/2008, ordenado pelo valor.
- 11.6. Os pedidos que o valor esteja entre R$ 1.000,00 e R$ 1.500,00.
- 11.7. Os pedidos que o valor não esteja entre R$ 100,00 e R$ 500,00.
- 11.8. Os pedidos do vendedor André, ordenado pelo valor em ordem decrescente.
- 11.9. Os pedidos do cliente Manoel, ordenado pelo valor em ordem crescente.
- 11.10. Os pedidos da cliente Jéssica que foram feitos pelo vendedor André.
- 11.11. Os pedidos que foram transportados pela transportadora União Transportes.
- 11.12. Os pedidos feitos pela vendedora Maria ou pela vendedora Aline.
- 11.13. Os clientes que moram em União da Vitória ou Porto União.
- 11.14. Os clientes que não moram em União da Vitória e nem em Porto União.
- 11.15. Os clientes que não informaram o logradouro.
- 11.16. Os clientes que moram em avenidas.
- 11.17. Os vendedores que o nome começa com a letra S.
- 11.18. Os vendedores que o nome termina com a letra A.
- 11.19. Os vendedores que o nome não começa com a letra A.
- 11.20. Os municípios que começam com a letra P e são de Santa Catarina.
- 11.21. As transportadoras que informaram o endereço.
- 11.22. Os itens do pedido 01.
- 11.23. Os itens do pedido 06 ou do pedido 10.

### 12. Funções agregadas

Faça consultas envolvendo cálculos agregados (médias, somatórios, contagens, valores máximos e mínimos) e agrupamentos, utilizando as tabelas comerciais do estudo de caso `pedido`.

- 12.1. A média dos valores de vendas dos vendedores que venderam mais que R$ 200,00.
- 12.2. Os vendedores que venderam mais que R$ 1.500,00.
- 12.3. O somatório das vendas de cada vendedor.
- 12.4. A quantidade de municípios.
- 12.5. A quantidade de municípios que são do Paraná ou de Santa Catarina.
- 12.6. A quantidade de municípios por estado.
- 12.7. A quantidade de clientes que informaram o logradouro.
- 12.8. A quantidade de clientes por município.
- 12.9. A quantidade de fornecedores.
- 12.10. A quantidade de produtos por fornecedor.
- 12.11. A média de preços dos produtos do fornecedor Cap. Computadores.
- 12.12. O somatório dos preços de todos os produtos.
- 12.13. O nome do produto e o preço somente do produto mais caro.
- 12.14. O nome do produto e o preço somente do produto mais barato.
- 12.15. A média de preço de todos os produtos.
- 12.16. A quantidade de transportadoras.
- 12.17. A média do valor de todos os pedidos.
- 12.18. O somatório do valor do pedido agrupado por cliente.
- 12.19. O somatório do valor do pedido agrupado por vendedor.
- 12.20. O somatório do valor do pedido agrupado por transportadora.
- 12.21. O somatório do valor do pedido agrupado pela data.
- 12.22. O somatório do valor do pedido agrupado por cliente, vendedor e transportadora.
- 12.23. O somatório do valor do pedido que esteja entre 01/04/2008 e 10/12/2009 e que seja maior que R$ 200,00.
- 12.24. A média do valor do pedido do vendedor André.
- 12.25. A média do valor do pedido da cliente Jéssica.
- 12.26. A quantidade de pedidos transportados pela transportadora BS. Transportes.
- 12.27. A quantidade de pedidos agrupados por vendedor.
- 12.28. A quantidade de pedidos agrupados por cliente.
- 12.29. A quantidade de pedidos entre 15/04/2008 e 25/04/2008.
- 12.30. A quantidade de pedidos que o valor seja maior que R$ 1.000,00.
- 12.31. A quantidade de microcomputadores vendida.
- 12.32. A quantidade de produtos vendida, agrupada por produto.
- 12.33. O somatório do valor dos produtos dos pedidos, agrupado por pedido.
- 12.34. A quantidade de produtos agrupados por pedido.
- 12.35. O somatório do valor total de todos os produtos do pedido.
- 12.36. A média dos produtos do pedido 06.
- 12.37. O valor do maior produto do pedido.
- 12.38. O valor do menor produto do pedido.
- 12.39. O somatório da quantidade de produtos por pedido.
- 12.40. O somatório da quantidade de todos os produtos do pedido.

### 13. Relacionamentos com joins

Faça consultas relacionando múltiplas tabelas por meio de chaves estrangeiras.

- 13.1. O nome do cliente, a profissão, a nacionalidade, o logradouro, o número, o complemento, o bairro, o município e a unidade de federação.
- 13.2. O nome do produto, o valor e o nome do fornecedor.
- 13.3. O nome da transportadora e o município.
- 13.4. A data do pedido, o valor, o nome do cliente, o nome da transportadora e o nome do vendedor.
- 13.5. O nome do produto, a quantidade e o valor unitário dos produtos do pedido.
- 13.6. O nome dos clientes e a data do pedido dos clientes que fizeram algum pedido (ordenado pelo nome do cliente).
- 13.7. O nome dos clientes e a data do pedido de todos os clientes, independente se tenham feito pedido (ordenado pelo nome do cliente).
- 13.8. O nome da cidade e a quantidade de clientes que moram naquela cidade.
- 13.9. O nome do fornecedor e a quantidade de produtos de cada fornecedor.
- 13.10. O nome do cliente e o somatório do valor do pedido (agrupado por cliente).
- 13.11. O nome do vendedor e o somatório do valor do pedido (agrupado por vendedor).
- 13.12. O nome da transportadora e o somatório do valor do pedido (agrupado por transportadora).
- 13.13. O nome do cliente e a quantidade de pedidos de cada um (agrupado por cliente).
- 13.14. O nome do produto e a quantidade vendida (agrupado por produto).
- 13.15. A data do pedido e o somatório do valor dos produtos do pedido (agrupado pela data do pedido).
- 13.16. A data do pedido e a quantidade de produtos do pedido (agrupado pela data do pedido).

### 14. Comandos adicionais (funções de data, texto e expressões condicionais)

- 14.1. O nome do cliente e somente o mês de nascimento. Caso a data de nascimento não esteja preenchida, mostrar a mensagem "Não informado".
- 14.2. O nome do cliente e somente o nome do mês de nascimento (Janeiro, Fevereiro etc). Caso a data de nascimento não esteja preenchida, mostrar a mensagem "Não informado".
- 14.3. O nome do cliente e somente o ano de nascimento. Caso a data de nascimento não esteja preenchida, mostrar a mensagem "Não informado".
- 14.4. O caractere 5 até o caractere 10 de todos os municípios.
- 14.5. O nome de todos os municípios em letras maiúsculas.
- 14.6. O nome do cliente e o gênero. Caso seja M, mostrar "Masculino", senão mostrar "Feminino".
- 14.7. O nome do produto e o valor. Caso o valor seja maior do que R$ 500,00, mostrar a mensagem "Acima de 500", caso contrário, mostrar a mensagem "Abaixo de 500".

### 15. Subconsultas

- 15.1. O nome dos clientes que moram na mesma cidade do cliente Manoel, excluindo o próprio Manoel do resultado.
- 15.2. A data e o valor dos pedidos cujo valor seja menor que a média do valor de todos os pedidos.
- 15.3. A data, o valor, o nome do cliente e o nome do vendedor dos pedidos cuja soma das quantidades de produtos seja igual ou superior a 2.
- 15.4. O nome dos clientes que moram na mesma cidade da transportadora "BS. Transportes".
- 15.5. O nome do cliente e o município dos clientes que moram na mesma cidade de qualquer uma das transportadoras cadastradas.
- 15.6. Reajuste em 5% o valor dos pedidos cujo somatório dos valores unitários dos produtos daquele pedido seja maior que a média dos valores unitários de todos os produtos vendidos, considerando todos os pedidos.
- 15.7. O nome de todos os clientes e a quantidade de pedidos feitos por cada um, incluindo os clientes que não fizeram nenhum pedido.
- 15.8. Para revisar, refaça o exercício anterior (15.7) utilizando GROUP BY, mostrando somente os clientes que fizeram pelo menos um pedido.

### 16. Views

- 16.1. O nome, a profissão, a nacionalidade, o complemento, o município, a unidade de federação, o bairro, o CPF, o RG, a data de nascimento, o gênero (mostrar "Masculino" ou "Feminino"), o logradouro, o número e as observações dos clientes.
- 16.2. O nome do município e o nome e a sigla da unidade da federação.
- 16.3. O nome do produto, o valor e o nome do fornecedor dos produtos.
- 16.4. O nome da transportadora, o logradouro, o número, o nome da unidade de federação e a sigla da unidade de federação das transportadoras.
- 16.5. A data do pedido, o valor, o nome da transportadora, o nome do cliente e o nome do vendedor dos pedidos.
- 16.6. O nome do produto, a quantidade, o valor unitário e o valor total dos produtos do pedido.

</details>