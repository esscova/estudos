/*
	funções agregadas (AVG, COUNT, SUM, MAX, MIN) e agrupamento (GROUP BY, HAVING)
*/

-- 12.1. A média dos valores de vendas dos vendedores que venderam mais que R$ 200,00.
SELECT 
	AVG(valor) AS "valor_medio",
	idvendedor
FROM pedido
GROUP BY idvendedor
HAVING AVG(valor) > 200;

-- 12.2. Os vendedores que venderam mais que R$ 1.500,00.
SELECT 
	idvendedor,
	SUM(valor) AS "total_vendas"
FROM pedido
GROUP BY idvendedor
HAVING SUM(valor) > 1500;

-- 12.3. O somatório das vendas de cada vendedor.
SELECT 
	idvendedor,
	SUM(valor) AS "total_vendas"
FROM pedido
GROUP BY idvendedor
ORDER BY total_vendas DESC;

-- 12.4. A quantidade de municípios.
SELECT 
	COUNT(*) AS "total_municipios" 
FROM municipio;

-- 12.5. A quantidade de municípios que são do Paraná ou de Santa Catarina. :: 16|24
SELECT COUNT(*) FROM municipio WHERE iduf IN (16,24);

-- 12.6. A quantidade de municípios por estado.
SELECT 
	iduf,
	COUNT(*) AS "total_municipios"
FROM municipio 
GROUP BY iduf;

-- 12.7. A quantidade de clientes que informaram o logradouro.
SELECT COUNT(*)
FROM cliente 
WHERE logradouro IS NOT NULL;

-- 12.8. A quantidade de clientes por município.
SELECT 
	idmunicipio,
	COUNT(*) AS "total_clientes"
FROM cliente
GROUP BY idmunicipio;

-- 12.9. A quantidade de fornecedores.
SELECT COUNT(*) FROM fornecedor;

-- 12.10. A quantidade de produtos por fornecedor.
SELECT 
	idfornecedor,
	COUNT(*) AS "total_produtos"
FROM produto
GROUP BY idfornecedor;

-- 12.11. A média de preços dos produtos do fornecedor Cap. Computadores. :: idfornecedor = 1
SELECT ROUND(AVG(valor),2) AS "valor_medio" FROM produto WHERE idfornecedor = 1;

-- 12.12. O somatório dos preços de todos os produtos.
SELECT SUM(valor) AS "total" FROM produto;

-- 12.13. O nome do produto e o preço somente do produto mais caro.
SELECT nome,valor FROM produto ORDER BY valor DESC LIMIT 1;

-- 12.14. O nome do produto e o preço somente do produto mais barato.
SELECT nome,valor FROM produto ORDER BY valor LIMIT 1;

-- 12.15. A média de preço de todos os produtos.
SELECT AVG(valor)::NUMERIC(10,2) AS "valor_medio" FROM produto;

-- 12.16. A quantidade de transportadoras.
SELECT COUNT(*) FROM transportadora;

-- 12.17. A média do valor de todos os pedidos.
SELECT AVG(valor)::NUMERIC(10,2) AS "valor_medio" FROM pedido;

-- 12.18. O somatório do valor do pedido agrupado por cliente.
SELECT
	idcliente,
	SUM(valor) AS "total"
FROM pedido
GROUP BY idcliente
ORDER BY idcliente;

-- 12.19. O somatório do valor do pedido agrupado por vendedor.
SELECT 
	idvendedor, 
	SUM(valor) AS "total"
FROM pedido
GROUP BY idvendedor
ORDER BY idvendedor;

-- 12.20. O somatório do valor do pedido agrupado por transportadora.
SELECT
	idtransportadora,
	SUM(valor)
FROM pedido
GROUP BY idtransportadora
ORDER BY idtransportadora;

-- 12.21. O somatório do valor do pedido agrupado pela data.
SELECT
	data_pedido,
	SUM(valor)
FROM pedido
GROUP BY data_pedido
ORDER BY data_pedido;

-- 12.22. O somatório do valor do pedido agrupado por cliente, vendedor e transportadora.
SELECT
	idcliente,
	idvendedor,
	idtransportadora,
	SUM(valor) AS total
FROM pedido
GROUP BY idcliente, idvendedor, idtransportadora;

-- 12.23. O somatório do valor do pedido que esteja entre 01/04/2008 e 10/12/2009 e que seja maior que R$ 200,00.
SELECT SUM(valor) AS total
FROM pedido
WHERE data_pedido BETWEEN '2008-04-01' AND '2009-12-10'
  AND valor > 200;

-- 12.24. A média do valor do pedido do vendedor André. :: idvendedor = 1
SELECT AVG(valor)::NUMERIC(10,2) AS valor_medio
FROM pedido
WHERE idvendedor = 1;

-- 12.25. A média do valor do pedido da cliente Jéssica. :: idcliente = 15
SELECT AVG(valor)::NUMERIC(10,2) AS valor_medio
FROM pedido
WHERE idcliente = 15;

-- 12.26. A quantidade de pedidos transportados pela transportadora BS. Transportes. :: idtransportadora = 1
SELECT COUNT(*) AS "qtd_pedidos" FROM pedido WHERE idtransportadora = 1;

-- 12.27. A quantidade de pedidos agrupados por vendedor.
SELECT 
	idvendedor,
	COUNT(*) AS "qtd_pedidos"
FROM pedido
GROUP BY idvendedor;

-- 12.28. A quantidade de pedidos agrupados por cliente.
SELECT 
	idcliente,
	COUNT(*) AS "qtd_pedidos"
FROM pedido
GROUP BY idcliente;

-- 12.29. A quantidade de pedidos entre 15/04/2008 e 25/04/2008.
SELECT COUNT(*) AS "qtd_pedidos"
FROM pedido 
WHERE data_pedido 
	BETWEEN '2008-04-15' AND '2008-04-25';

-- 12.30. A quantidade de pedidos que o valor seja maior que R$ 1.000,00.
SELECT COUNT(*) AS "qtd_pedidos" FROM pedido WHERE valor > 1000;

-- 12.31. A quantidade de microcomputadores vendida. :: idproduto=1
SELECT SUM(quantidade) AS "total_vendido" FROM pedido_produto WHERE idproduto = 1;

-- 12.32. A quantidade de produtos vendida, agrupada por produto.
SELECT idproduto, SUM(quantidade) AS "total_vendido"
FROM pedido_produto
GROUP BY idproduto;

-- 12.33. O somatório do valor dos produtos dos pedidos, agrupado por pedido.
SELECT idpedido, SUM(valor_unitario) AS total
FROM pedido_produto
GROUP BY idpedido;

-- 12.34. A quantidade de produtos agrupados por pedido.
SELECT 
 idpedido,
 SUM(quantidade) 
FROM pedido_produto
GROUP BY idpedido;

-- 12.35. O somatório do valor total de todos os produtos do pedido.
SELECT SUM(valor_unitario) AS total
FROM pedido_produto;

-- 12.36. A média dos produtos do pedido 06.
SELECT 
	idpedido,
	AVG(valor_unitario)
FROM pedido_produto
WHERE idpedido = 6
GROUP BY idpedido;

-- 12.37. O valor do maior produto do pedido.
SELECT MAX(valor_unitario) FROM pedido_produto;

-- 12.38. O valor do menor produto do pedido.
SELECT MIN(valor_unitario) FROM pedido_produto;


-- 12.39. O somatório da quantidade de produtos por pedido.
SELECT idpedido, SUM(quantidade) FROM pedido_produto GROUP BY idpedido;

-- 12.40. O somatório da quantidade de todos os produtos do pedido.
SELECT SUM(quantidade) FROM pedido_produto;