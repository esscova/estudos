/*
	COMANDOS ADICIONAIS - EXTRACT, SUBSTRING, UPPER, COALESCE, CASE
*/

-- 14.1. O nome do cliente e somente o mês de nascimento. Caso a data de nascimento não esteja preenchida, mostrar a mensagem "Não informado".
SELECT
	nome,
	COALESCE(EXTRACT(MONTH FROM data_nascimento)::TEXT, 'NÃO INFORMADO') AS mes_nascimento
FROM cliente;

-- 14.2. O nome do cliente e somente o nome do mês de nascimento (Janeiro, Fevereiro etc). Caso a data de nascimento não esteja preenchida, mostrar a mensagem "Não informado".
SELECT 
	nome,
	CASE EXTRACT(MONTH FROM data_nascimento)
		WHEN  1 THEN 'Janeiro'
		WHEN  2 THEN 'Fevereiro'
		WHEN  3 THEN 'Março'
		WHEN  4 THEN 'Abril'
		WHEN  5 THEN 'Maio'
		WHEN  6 THEN 'Junho'
		WHEN  7 THEN 'Julho'
		WHEN  8 THEN 'Agosto'
		WHEN  9 THEN 'Setembro'
		WHEN 10 THEN 'Outubro'
		WHEN 11 THEN 'Novembro'
		WHEN 12 THEN 'Dezembro'
		ELSE 'Não Informado'
	END AS mes
FROM cliente;

-- 14.3. O nome do cliente e somente o ano de nascimento. Caso a data de nascimento não esteja preenchida, mostrar a mensagem "Não informado".
SELECT
	nome,
	COALESCE(EXTRACT(YEAR FROM data_nascimento)::TEXT, 'NÃO INFORMADO') AS ano_nascimento
FROM cliente;

-- 14.4. O caractere 5 até o caractere 10 de todos os municípios.
SELECT
	SUBSTRING(nome,5,10) AS nome
FROM municipio;

-- 14.5. O nome de todos os municípios em letras maiúsculas.
SELECT
	UPPER(nome) AS municipio
FROM municipio;

-- 14.6. O nome do cliente e o gênero. Caso seja M, mostrar "Masculino", senão mostrar "Feminino".
SELECT
	nome, 
	CASE WHEN genero = 'M' THEN 'Masculino' ELSE 'Feminino' END
FROM cliente;

-- 14.7. O nome do produto e o valor. Caso o valor seja maior do que R$ 500,00, mostrar a mensagem "Acima de 500", caso contrário, mostrar a mensagem "Abaixo de 500".
SELECT 
	nome, valor,
	CASE
		WHEN valor >= 500 THEN 'IGUAL OU ACIMA DE 500'
		ELSE 'ABAIXO DE 500'
		END AS faixa	
FROM  produto;