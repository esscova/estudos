# Guia de exercícios – Trilha Pandas (Luiza Vieira)
**Dataset:** `apple_products_pricing_2020_2026.csv` (80.000 linhas, 14 colunas, 2020-09-19 a 2026-07-31)

Link: https://raw.githubusercontent.com/suajornadadedados/Pandas/refs/heads/main/data/apple_products_pricing_2020_2026.csv

## Antes de começar: conhecendo o dataset

| Coluna | O que representa |
|---|---|
| `Date` | Data da observação (chega como texto) |
| `Platform` | Loja: Amazon ou Flipkart |
| `Product_Category` | iPhone, Mac, Watch ou iPad |
| `Model_Name` | Modelo e configuração (ex.: "iPhone 15 Pro Max 256GB") |
| `Condition` | New ou Renewed/Refurbished |
| `Launch_Price_USD` / `Launch_Price_INR` | Preço de lançamento em dólar e rupia |
| `Current_Price_USD` / `Current_Price_INR` | Preço da observação em dólar e rupia |
| `Discount_Pct` | Desconto em % (negativo = acima do preço de lançamento) |
| `Sale_Event` | Evento de venda (Black Friday, Prime Day, etc.) ou vazio |
| `Stock_Status` | In Stock, Low Stock ou Out of Stock |
| `Rating` / `Reviews_Count` | Nota média e quantidade de avaliações |

> **Atenção:** a coluna `Sale_Event` usa a palavra `None` para indicar "sem evento". O Pandas, por padrão, interpreta `None` como valor ausente. Guarde isso: ele será importante na Aula 7.

---

## Aula 1 – Definições, quando usar e quando não usar

**Exercício 1.1 – Reflexão**
Responda com suas palavras (sem código):
1. Por que este dataset (80 mil linhas) justifica usar Pandas em vez de abrir o CSV no Excel?
2. Dê um exemplo de análise sobre este arquivo em que o Pandas *não* seria a melhor ferramenta (ex.: visualizar um gráfico final para apresentação, ou consultar um banco com milhões de registros em tempo real). Justifique.

> *O Pandas carrega o dataset inteiro na memória RAM, o que torna filtros, agregações e ordenações rápidas e reproduzíveis em 80 mil linhas. Em cenários com poucos registros, o Excel é mais simples e direto; Agora quando o arquivo não cabe na memória, o Pandas se torna limitado, e ferramentas como SQL, Polars ou Spark passam a ser mais adequadas.*

**Exercício 1.2 – Classificação**
Para cada tarefa, diga se você usaria Pandas, Excel ou SQL, e por quê:
- a) Calcular o desconto médio por categoria de produto.
- b) Enviar uma planilha de preços atual para um gestor que não usa código.
- c) Cruzar esta tabela com uma tabela de estoque armazenada em um banco de dados corporativo.

> *Um desconto médio, dependendo do volume de dados, o Excel pode suprir, entretanto se o dataset já estiver em um pipeline Python, o Pandas automatiza o cálculo rapidamente; enviar uma planilha para que não tem uso de códigos certamente Excel; quando estamos em banco de dados e junções de tabelas usaremos a linguagem de consulta SQL.*

---

## Aula 2 – Iniciando um projeto com Pandas (notebooks, VS Code e uv)

**Exercício 2.1 – Estrutura do projeto**
1. Crie uma pasta `analise_apple/` com subpastas `data/` e `notebooks/`.
2. Coloque o CSV dentro de `data/`.
3. Inicialize o projeto com `uv init` e adicione o pandas com `uv add pandas`.

```powershell
mkdir analise_apple
cd analise_apple
mkdir data, notebooks
mv ..\apple.csv data\apple.csv
uv init
uv add pandas
```

**Exercício 2.2 – Primeiro notebook**
Em um notebook novo, execute:
```python
import pandas as pd
print(pd.__version__)
```
Explique em uma frase o que o `as pd` faz.

> *O `as pd` define um apelido (alias) curto para o módulo `pandas`, facilitando e agilizando a escrita do código ao referenciar suas funções.* 

**Exercício 2.3 – Checklist de sanidade**
Confirme que o ambiente funciona: o notebook roda do início ao fim sem erro, o kernel selecionado é o do ambiente do projeto e o arquivo CSV está no caminho certo.

---

## Aula 3 – Importando dados e reconhecendo DataFrames e Series

**Exercício 3.1 – Importação**
1. Importe o CSV usando o link (`pd.read_csv(url)`) e depois usando o arquivo local. Os dois resultados são iguais? Como verificar?

    > *Os dois resultados são iguais, pois o arquivo local é uma cópia do arquivo do link. A verificação rápida é `df1.equals(df2)`, que retorna `True` ou `False`: ela compara índices, colunas, valores e tipos, e considera `NaN` na mesma posição como iguais. Atenção: o `equals` é rígido com tipos (um `int64` contra um `float64` com o mesmo número retorna `False`); para comparar floats com tolerância, usa-se `pd.testing.assert_frame_equal(df1, df2, check_exact=False)`. Se os DataFrames tivessem os mesmos rótulos de índice e colunas, mas valores diferentes, seria possível localizar as diferenças com `df1.compare(df2)`, que retorna lado a lado (`self` e `other`) apenas as células que mudaram. Se os rótulos não forem idênticos, o `compare` levanta `ValueError`.*

2. Quantas linhas e colunas tem o DataFrame? Use `.shape`.

    > *`df.shape` retorna a tupla `(80000, 14)`, ou seja, 80.000 linhas (registros) e 14 colunas (atributos).*

**Exercício 3.2 – DataFrame ou Series?**
Sem executar, preveja o tipo de cada expressão. Depois confirme com `type()`:
```python
df
df["Model_Name"]
df[["Platform", "Rating"]]
df["Rating"].mean()
```
Explique com suas palavras a diferença entre DataFrame e Series.

> *Previsões: `df` é um DataFrame; `df["Model_Name"]` é uma Series (colchetes simples retornam uma coluna); `df[["Platform", "Rating"]]` é um DataFrame (colchetes duplos, com uma lista de colunas, mantêm a estrutura de tabela); `df["Rating"].mean()` é um escalar (`numpy.float64`), pois a agregação reduz a Series a um único valor. Confirmação com `type()`.*

> *Diferença: um DataFrame é uma estrutura bidimensional rotulada (linhas com índice e colunas com nomes), que pode ter tipos diferentes em cada coluna, como uma tabela. Uma Series é uma estrutura unidimensional rotulada (valores com índice) de um único tipo, equivalente a uma coluna. Um DataFrame é um conjunto de Series que compartilham o mesmo índice.*

**Exercício 3.3 – Parâmetros da leitura**
1. Leia o arquivo apenas com as colunas `Date`, `Model_Name`, `Current_Price_USD` (use `usecols`).

    > *Com `usecols=["Date", "Model_Name", "Current_Price_USD"]` retorna um DataFrame de shape `(80000, 3)`, carregando só as colunas necessárias (economiza memória e tempo).*

2. Leia o arquivo de novo, sem alterar nada, e descubra quantos valores de `Sale_Event` viraram `NaN`. Em seguida, leia novamente com `keep_default_na=False` e compare. O que mudou?

    > *Com a leitura padrão, `Sale_Event` carrega 73.351 valores ausentes (`NaN`), pois o Pandas interpreta o texto `None` do CSV como valor nulo (assim como `NA`, `NaN`, `null` e células vazias). Com `keep_default_na=False`, esses valores não são convertidos: `Sale_Event` fica com 0 `NaN` e os 73.351 registros aparecem como a string `"None"`, o que eleva os valores distintos de 4 para 5. Nesse dataset, `None` significa "sem evento de venda", e não "dado faltante". O parâmetro afeta todas as colunas da leitura, não só `Sale_Event`.*

---

## Aula 4 – Explorando o DataFrame antes da análise

**Exercício 4.1 – Primeiro olhar**
1. Mostre as 10 primeiras linhas (`head`), as 5 últimas (`tail`) e 8 linhas aleatórias (`sample`, com `random_state=42`).
2. Por que `random_state` é útil? O que acontece se você não usar?

**Exercício 4.2 – Estrutura**
1. Liste as colunas (`columns`) e os tipos (`dtypes`).
2. A coluna `Date` é `object`/`str`. Por que isso é um problema para análises de tempo? (Não corrija ainda, a Aula 7 trata disso.)
3. Use `info()` e escreva o que ele diz sobre memória e valores não nulos.

**Exercício 4.3 – Valores únicos**
Use `unique()` e `nunique()` para responder:
- a) Quais são as plataformas e as categorias de produto?
- b) Quantos modelos diferentes existem em `Model_Name`?
- c) Quais são os valores de `Stock_Status`?
- d) Quais são os valores de `Sale_Event`? (Atenção ao que aparece como `NaN`.)

**Exercício 4.4 – Perguntas antes do código**
Antes de escrever qualquer código, escreva pelo menos 5 perguntas que você gostaria de responder com este dataset. Depois, identifique quais colunas cada pergunta precisa. Exemplo: *"Qual iPhone teve o maior desconto na Black Friday?"* → `Model_Name`, `Discount_Pct`, `Sale_Event`.

**Exercício 4.5 – Estatísticas básicas**
Use `describe()` e responda:
- a) Qual é o preço de lançamento médio em USD?
- b) Qual é o maior desconto registrado?
- c) O desconto (`Discount_Pct`) tem valores negativos. O que isso significa no contexto do dataset?

---

## Aula 5 – Filtrando dados

**Exercício 5.1 – Filtros simples**
1. Mostre apenas as linhas de `Product_Category == "Mac"`.
2. Mostre apenas as linhas do `Model_Name` "iPhone 15 Pro Max 256GB".
3. Quantas observações existem para essa combinação? Use `.shape[0]` ou `len()`.

**Exercício 5.2 – Operadores e combinações**
Use `&` e `|` (sempre entre parênteses):
1. Produtos `New` com `Current_Price_USD` abaixo de 500.
2. Observações da plataforma `Amazon` **ou** que estejam em `Low Stock`.
3. Observações de iPads que estão `Renewed/Refurbished` **e** com `Rating` maior ou igual a 4.5.

**Exercício 5.3 – isin()**
1. Filtre as linhas cujo `Sale_Event` seja Black Friday ou Prime Day.
2. Filtre as linhas cuja `Product_Category` seja iPhone, Watch ou iPad, sem repetir condições com `|`.
3. Use `~` para inverter: quais linhas *não* são de Amazon?

**Exercício 5.4 – Desafio de filtro**
Encontre as observações que atendem **todas** as condições abaixo e diga quantas são:
- Desconto (`Discount_Pct`) maior que 30%
- `Stock_Status` diferente de `Out of Stock`
- Evento de venda preenchido (não vazio)

Se o resultado estiver vazio ou muito grande, reflita: a condição está correta ou você esqueceu algum parêntese?

---

## Aula 6 – Transformando e organizando os dados

**Exercício 6.1 – Novas colunas**
1. Crie `Economia_USD` = `Launch_Price_USD` − `Current_Price_USD`.
2. Crie `Em_Promocao` com `True` se `Discount_Pct > 0`, senão `False`.
3. Confira a fórmula de `Discount_Pct` com algumas linhas: o valor bate com `(Launch − Current) / Launch × 100`? O que muda?

**Exercício 6.2 – Renomear e remover**
1. Renomeie `Current_Price_USD` para `Preco_Atual_USD` e `Model_Name` para `Modelo`.
2. Remova as colunas em INR (`Launch_Price_INR` e `Current_Price_INR`). Use `drop` e depois confirme com `columns`.
3. Pergunta: você remove colunas **em memória** (sem salvar). Por que esse cuidado é importante em uma análise?

**Exercício 6.3 – Ordenação**
1. Ordene por `Current_Price_USD` do maior para o menor e mostre os 10 primeiros.
2. Ordene por `Product_Category` (crescente) e, dentro de cada categoria, por `Rating` (decrescente).
3. Explique por que a ordem das linhas muda o que você vê, mas não muda os dados.

---

## Aula 7 – Tratamento de dados ausentes e tipos

**Exercício 7.1 – Investigar ausentes**
1. Use `isna().sum()` para contar valores ausentes em cada coluna.
2. Só `Sale_Event` tem ausentes? Confirme. Se a resposta for "sim, por causa do `None`", explique a diferença entre "ausente de verdade" e "ausente porque a loja não usou evento".

**Exercício 7.2 – Tratar ausentes**
Duas formas de tratar `Sale_Event`:
- a) Use `fillna("Sem evento")` e conte os valores.
- b) Use `dropna(subset=["Sale_Event"])` e compare quantas linhas sobram.
Qual dos dois faz sentido para esta análise? Por quê? Qual você **não** deveria usar e por quê?

**Exercício 7.3 – Tipos**
1. Converta `Date` com `pd.to_datetime`. Confirme com `dtypes`.
2. Crie as colunas `Ano` e `Mes` com `.dt.year` e `.dt.month`.
3. Quantas observações existem por ano? Qual ano tem mais registros?

**Exercício 7.4 – Valores inválidos (experimento)**
Nem sempre os dados estão limpos. Teste o comportamento com uma série de exemplo:
```python
s = pd.Series(["10", "abc", "3.5", None])
```
1. Tente `s.astype(float)`. O que acontece?
2. Tente `pd.to_numeric(s, errors="coerce")`. O que muda?
3. Explique a diferença entre `astype` e `to_numeric` quando há valores inválidos.

---

## Desafio final – Pensando com dados

Responda às perguntas de negócio abaixo. Para cada uma, escreva: **pergunta**, **código**, **resposta em uma frase**.

1. Qual categoria de produto teve o maior desconto médio durante a Black Friday?
2. Qual plataforma (Amazon ou Flipkart) tem a maior proporção de observações `Out of Stock`?
3. Como evoluiu o preço médio atual do iPhone 15 em USD ao longo dos anos?
4. Em média, a nota (`Rating`) dos produtos `New` é maior que a dos `Renewed/Refurbished`? Quanto?
5. Quanto, em média, uma pessoa economizou comprando um produto `Renewed/Refurbished` em vez de `New` da mesma categoria?
6. Escolha uma pergunta **sua** sobre os dados, faça o caminho completo (filtrar, transformar, tratar, responder) e explique o raciocínio.

**Regra de ouro:** se você usar IA para ajudar, peça que ela explique cada linha e confira o resultado com outra forma de cálculo. O objetivo é pensar com os dados, não só copiar código.
