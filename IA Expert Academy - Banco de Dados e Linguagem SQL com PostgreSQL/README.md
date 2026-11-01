# Banco de Dados e Linguagem SQL com PostgreSQL

Exercícios e scripts do curso [Banco de Dados e Linguagem SQL com PostgreSQL](https://iaexpert.academy/cursos-online-assinatura/banco-de-dados-sql-postgresql/), de Jones Granatyr (IAExpert Academy), resolvidos de forma independente e organizados por parte.

Este projeto faz parte do monorepo `estudos`.

## Estrutura

| Parte | Pasta | Banco | Exercícios | Conteúdo |
|---|---|---|---|---|
| 1 | `Parte 1 - fundamentos/` | `pedido` | 01 - 16 | Criação de banco e tabelas, `INSERT`, `UPDATE`, `DELETE`, normalização, consultas simples, funções agregadas, joins, comandos adicionais, subconsultas e views |
| 2 | `Parte 2 - topicos avançados/` | `pedido` | 17 - 19 | Sequences e autoincremento, valores default, índices |
| 3 | `Parte 3 - banco de dados biblioteca/` | `biblioteca` | 01 - 51 | Avaliação prática: do zero, com criação de tabelas, consultas, agrupamentos, joins, subconsultas e views |
| 4 | `Parte 4 - topicos especiais/` | `pedido` | 20 - 24 | Funções, stored procedures, triggers, domínios, usuários e permissões |

Cada pasta tem um `README` com os enunciados e uma tabela que relaciona cada exercício ao seu arquivo `.sql`.

## Requisitos

- PostgreSQL 16 (testado na versão 16.15)
- `psql`, ou outro cliente SQL como o pgAdmin
- Um usuário com permissão para criar bancos e papéis (nos exemplos, `postgres`)

## Como executar

Os arquivos são numerados na ordem em que devem rodar. O banco `pedido` é construído ao longo das Partes 1, 2 e 4. A Parte 3 é independente e usa o banco `biblioteca`.

### Banco `pedido` (Partes 1, 2 e 4)

```bash
# Parte 1: o 01 cria o banco, os demais rodam dentro dele
psql -U postgres -f "Parte 1 - fundamentos/01_criacao-bd.sql"
for f in "Parte 1 - fundamentos"/{02..16}_*.sql; do psql -U postgres -d pedido -f "$f"; done

# Parte 2
for f in "Parte 2 - topicos avançados"/{17..19}_*.sql; do psql -U postgres -d pedido -f "$f"; done

# Parte 4
for f in "Parte 4 - topicos especiais"/{20..24}_*.sql; do psql -U postgres -d pedido -f "$f"; done
```

### Banco `biblioteca` (Parte 3)

```bash
psql -U postgres -f "Parte 3 - banco de dados biblioteca/01_criacao-bd.sql"
for f in "Parte 3 - banco de dados biblioteca"/{02..11}_*.sql; do psql -U postgres -d biblioteca -f "$f"; done
```

### Observações

- Os scripts têm `UPDATE`, `DELETE` e `INSERT` de teste e não são idempotentes. Para repetir a execução, recrie o banco antes (`DROP DATABASE pedido;` ou `DROP DATABASE biblioteca;`).
- Os papéis criados na Parte 4 (`gerente`, `estagiario`, `atendente`, `maria`, `pedro`, `joao`) são globais do servidor. Remova-os com `DROP ROLE` antes de rodar a Parte 4 de novo.
- As senhas dos usuários do exercício 24 são de estudo. Não use em outro ambiente.
- O script `07_normalizar-tabela-cliente.sql` tem um `SELECT` que dá erro de propósito, antes do `ALTER TABLE ... ADD`. Por isso, não rode a Parte 1 com `ON_ERROR_STOP`.

## Convenções

- **Arquivos:** `NN_descricao.sql`, com numeração contínua; nos arquivos de exercícios, `NN_exercicios-tema.sql`.
- **Exercícios:** cada item é identificado por um comentário `-- NN.N.` (Partes 1, 2 e 4) ou `-- N#` (Parte 3, numeração do professor).
- **Constraints:** nome completo da tabela e da coluna, com prefixo `pk_`, `fk_` ou `un_`. Exemplo: `pk_profissao_idprofissao`, `fk_cliente_idprofissao`.
- **Sequences:** `sq_<tabela>_id`.
- **Valores monetários:** `numeric(12,2)`.
- **Aliases:** `snake_case`.
- **Valores fixos de ID:** anotados em comentário com `::`. Exemplo: `-- bookman::1`.
