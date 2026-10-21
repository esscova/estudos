# Parte 3: Avaliação Prática, Banco de Dados Biblioteca

Notas de estudo referentes ao curso [Banco de Dados e Linguagem SQL com PostgreSQL](https://iaexpert.academy/cursos-online-assinatura/banco-de-dados-sql-postgresql/), de Jones Granatyr (IAExpert Academy).

Avaliação prática do curso: um novo estudo de caso, independente do banco `pedido`, que parte da criação do banco `biblioteca` e percorre todo o conteúdo visto (criação de tabelas, inserção, índices, consultas simples, agrupamentos, joins, comandos diversos, subconsultas e views). A numeração dos exercícios segue a do professor. Cada exercício é documentado como comentário dentro do arquivo `.sql` correspondente, com o enunciado resumido antes do código.

Ambiente utilizado: `Banco de Dados/ambientes/postgres/`.

## Scripts

| Exercício | Arquivo | Tema |
|---|---|---|
| **Bloco A: Estrutura e dados** | | |
| 01 | `01_criacao-bd.sql` | Criação do banco de dados |
| 02 - 07 | `02_criacao-tabelas-editora-categoria-autor.sql` | Criação e inserção de editora, categoria e autor |
| 08 - 11 | `03_criacao-tabelas-livro-livro_autor.sql` | Criação e inserção de livro e livro_autor |
| 12 - 17 | `04_criacao-tabelas-aluno-emprestimo.sql` | Criação e inserção de aluno, emprestimo e emprestimo_livro |
| 18 | `05_indices.sql` | Índices |
| **Bloco B: Consultas** | | |
| 19 - 25 | `06_exercicios-consultas-simples.sql` | Consultas simples (ORDER BY, LIKE, IN/OR, BETWEEN) |
| 26 - 32 | `07_exercicios-agrupamento-simples.sql` | Funções agregadas (COUNT, SUM, AVG, MAX, MIN) |
| 33 - 37 | `08_exercicios-joins.sql` | Joins e views |
| 38 - 43 | `09_exercicios-agrupamento-join.sql` | Agrupamento com joins (GROUP BY, HAVING) |
| 44 - 48 | `10_exercicios-comandos-diversos.sql` | Funções de texto, data e expressões condicionais (UPPER, EXTRACT, SUBSTRING, CASE) |
| 49 - 51 | `11_exercicios-subconsultas.sql` | Subconsultas |

## Exercícios

<details>
<summary>Bloco A: Estrutura e dados (01 - 18)</summary>

### 01. Criar o banco de dados

Crie um banco de dados chamado `biblioteca`.

### 02. Criar tabela `editora`

Crie a tabela `editora`, com os seguintes atributos:

- `ideditora`: inteiro, obrigatório, chave primária, com autoincremento
- `nome`: caractere, obrigatório, único

### 03. Popular a tabela `editora`

Insira as editoras abaixo na tabela `editora`.

| Nome |
|---|
| Bookman |
| Edgard Blusher |
| Nova Terra |
| Brasport |

### 04. Criar tabela `categoria`

Crie a tabela `categoria`, com os seguintes atributos:

- `idcategoria`: inteiro, obrigatório, chave primária, com autoincremento
- `nome`: caractere, obrigatório, único

### 05. Popular a tabela `categoria`

Insira as categorias abaixo na tabela `categoria`.

| Nome |
|---|
| Banco de Dados |
| HTML |
| Java |
| PHP |

### 06. Criar tabela `autor`

Crie a tabela `autor`, com os seguintes atributos:

- `idautor`: inteiro, obrigatório, chave primária, com autoincremento
- `nome`: caractere, obrigatório

### 07. Popular a tabela `autor`

Insira os autores abaixo na tabela `autor`.

| Nome |
|---|
| Waldemar Setzer |
| Flávio Soares |
| John Watson |
| Rui Rossi dos Santos |
| Antonio Pereira de Resende |
| Claudiney Calixto Lima |
| Evandro Carlos Teruel |
| Ian Graham |
| Fabrício Xavier |
| Pablo Dalloglio |

### 08. Criar tabela `livro`

Crie a tabela `livro`, com os seguintes atributos:

- `idlivro`: inteiro, obrigatório, chave primária, com autoincremento
- `ideditora`: inteiro, obrigatório, chave estrangeira para a tabela `editora`
- `idcategoria`: inteiro, obrigatório, chave estrangeira para a tabela `categoria`
- `nome`: caractere, obrigatório, único

### 09. Popular a tabela `livro`

Insira os livros abaixo na tabela `livro`. Editora e categoria são identificadas pelo nome.

| Editora | Categoria | Nome |
|---|---|---|
| Edgard Blusher | Banco de Dados | Banco de Dados – 1 Edição |
| Bookman | Banco de Dados | Oracle DataBase 11G Administração |
| Nova Terra | Java | Programação de Computadores em Java |
| Brasport | Java | Programação Orientada a Aspectos em Java |
| Brasport | HTML | HTML5 – Guia Prático |
| Nova Terra | HTML | XHTML: Guia de Referência para Desenvolvimento na Web |
| Bookman | PHP | PHP para Desenvolvimento Profissional |
| Edgard Blusher | PHP | PHP com Programação Orientada a Objetos |

### 10. Criar tabela `livro_autor`

Crie a tabela `livro_autor`, com os seguintes atributos:

- `idlivro`: inteiro, obrigatório, chave estrangeira para a tabela `livro`
- `idautor`: inteiro, obrigatório, chave estrangeira para a tabela `autor`
- chave primária composta pelos campos `idlivro` e `idautor`

### 11. Popular a tabela `livro_autor`

Insira os vínculos abaixo na tabela `livro_autor`. Livro e autor são identificados pelo nome.

| Livro | Autor |
|---|---|
| Banco de Dados – 1 Edição | Waldemar Setzer |
| Banco de Dados – 1 Edição | Flávio Soares |
| Oracle DataBase 11G Administração | John Watson |
| Programação de Computadores em Java | Rui Rossi dos Santos |
| Programação Orientada a Aspectos em Java | Antonio Pereira de Resende |
| Programação Orientada a Aspectos em Java | Claudiney Calixto Lima |
| HTML5 – Guia Prático | Evandro Carlos Teruel |
| XHTML: Guia de Referência para Desenvolvimento na Web | Ian Graham |
| PHP para Desenvolvimento Profissional | Fabrício Xavier |
| PHP com Programação Orientada a Objetos | Pablo Dalloglio |

### 12. Criar tabela `aluno`

Crie a tabela `aluno`, com os seguintes atributos:

- `idaluno`: inteiro, obrigatório, chave primária, com autoincremento
- `nome`: caractere, obrigatório

### 13. Popular a tabela `aluno`

Insira os alunos abaixo na tabela `aluno`.

| Nome |
|---|
| Mario |
| João |
| Paulo |
| Pedro |
| Maria |

### 14. Criar tabela `emprestimo`

Crie a tabela `emprestimo`, com os seguintes atributos:

- `idemprestimo`: inteiro, obrigatório, chave primária, com autoincremento
- `idaluno`: inteiro, obrigatório, chave estrangeira para a tabela `aluno`
- `data_emprestimo`: data, obrigatória, com valor padrão igual à data atual do sistema
- `data_devolucao`: data, obrigatória
- `valor`: decimal, obrigatório
- `devolvido`: caractere, obrigatório, somente um caractere

### 15. Popular a tabela `emprestimo`

Insira os empréstimos abaixo na tabela `emprestimo`. O aluno é identificado pelo nome.

| Aluno | Empréstimo | Devolução | Valor | Devolvido |
|---|---|---|---|---|
| Mario | 02/05/2012 | 12/05/2012 | 10,00 | S |
| Mario | 23/04/2012 | 03/05/2012 | 5,00 | N |
| João | 10/05/2012 | 20/05/2012 | 12,00 | N |
| Paulo | 10/05/2012 | 20/05/2012 | 8,00 | S |
| Pedro | 05/05/2012 | 15/05/2012 | 15,00 | N |
| Pedro | 07/05/2012 | 17/05/2012 | 20,00 | S |
| Pedro | 08/05/2012 | 18/05/2012 | 5,00 | S |

### 16. Criar tabela `emprestimo_livro`

Crie a tabela `emprestimo_livro`, com os seguintes atributos:

- `idemprestimo`: inteiro, obrigatório, chave estrangeira para a tabela `emprestimo`
- `idlivro`: inteiro, obrigatório, chave estrangeira para a tabela `livro`
- chave primária composta pelos campos `idemprestimo` e `idlivro`

### 17. Popular a tabela `emprestimo_livro`

Insira os livros de cada empréstimo abaixo na tabela `emprestimo_livro`. O empréstimo é identificado pelo aluno e pela ordem em que foi feito, e o livro pelo nome.

| Empréstimo | Livro |
|---|---|
| Primeiro empréstimo do Mario | Banco de Dados – 1 Edição |
| Segundo empréstimo do Mario | Programação Orientada a Aspectos em Java |
| Segundo empréstimo do Mario | Programação de Computadores em Java |
| Empréstimo do João | Oracle DataBase 11G Administração |
| Empréstimo do João | PHP para Desenvolvimento Profissional |
| Empréstimo do Paulo | HTML5 – Guia Prático |
| Primeiro empréstimo do Pedro | Programação Orientada a Aspectos em Java |
| Segundo empréstimo do Pedro | XHTML: Guia de Referência para Desenvolvimento na Web |
| Segundo empréstimo do Pedro | Banco de Dados – 1 Edição |
| Terceiro empréstimo do Pedro | PHP com Programação Orientada a Objetos |

### 18. Criar índices

Crie os índices abaixo.

| Tabela | Campo |
|---|---|
| `emprestimo` | `data_emprestimo` |
| `emprestimo` | `data_devolucao` |

</details>

<details>
<summary>Bloco B: Consultas (19 - 51)</summary>

### Consultas simples (19 - 25)

- 19. O nome dos autores em ordem alfabética.
- 20. O nome dos alunos que começam com a letra P.
- 21. O nome dos livros da categoria Banco de Dados ou Java.
- 22. O nome dos livros da editora Bookman.
- 23. Os empréstimos realizados entre 05/05/2012 e 10/05/2012.
- 24. Os empréstimos que não foram feitos entre 05/05/2012 e 10/05/2012.
- 25. Os empréstimos que os livros já foram devolvidos.

### Consultas com agrupamento simples (26 - 32)

- 26. A quantidade de livros.
- 27. O somatório do valor dos empréstimos.
- 28. A média do valor dos empréstimos.
- 29. O maior valor dos empréstimos.
- 30. O menor valor dos empréstimos.
- 31. O somatório do valor do empréstimo que estão entre 05/05/2012 e 10/05/2012.
- 32. A quantidade de empréstimos que estão entre 01/05/2012 e 05/05/2012.

### Consultas com join (33 - 37)

- 33. O nome do livro, a categoria e a editora (`livro`). Criar uma view.
- 34. O nome do livro e o nome do autor (`livro_autor`). Criar uma view.
- 35. O nome dos livros do autor Ian Graham (`livro_autor`).
- 36. O nome do aluno, a data do empréstimo e a data de devolução (`emprestimo`).
- 37. O nome de todos os livros que foram emprestados (`emprestimo_livro`).

### Consultas com agrupamento + join (38 - 43)

- 38. O nome da editora e a quantidade de livros de cada editora (`livro`).
- 39. O nome da categoria e a quantidade de livros de cada categoria (`livro`).
- 40. O nome do autor e a quantidade de livros de cada autor (`livro_autor`).
- 41. O nome do aluno e a quantidade de empréstimos de cada aluno (`emprestimo`).
- 42. O nome do aluno e o somatório do valor total dos empréstimos de cada aluno (`emprestimo`).
- 43. O nome do aluno e o somatório do valor total dos empréstimos de cada aluno, somente daqueles cujo somatório for maior do que 12,00 (`emprestimo`).

### Consultas com comandos diversos (44 - 48)

- 44. O nome de todos os alunos em ordem decrescente e em letra maiúscula.
- 45. Os empréstimos que foram feitos no mês 04 de 2012.
- 46. Todos os campos do empréstimo. Caso já tenha sido devolvido, mostrar a mensagem "Devolução completa", senão "Em atraso".
- 47. Somente o caractere 5 até o caractere 10 do nome dos autores.
- 48. O valor do empréstimo e somente o mês da data de empréstimo, escrito por extenso ("Janeiro", "Fevereiro" etc).

### Subconsultas (49 - 51)

- 49. A data do empréstimo e o valor dos empréstimos cujo valor seja maior que a média de todos os empréstimos.
- 50. A data do empréstimo e o valor dos empréstimos que possuem mais de um livro.
- 51. A data do empréstimo e o valor dos empréstimos cujo valor seja menor que a soma de todos os empréstimos.

</details>