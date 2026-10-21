/*
	JOINS
*/

-- 13.1. O nome do cliente, a profissão, a nacionalidade, o logradouro, o número, o complemento, o bairro, o município e a unidade de federação.
select 
	c.nome,
	p.nome as profissao,
	n.nome as nacionalidade,
	c.logradouro,
	c.numero,
	comp.nome as complemento,
	b.nome as bairro,
	m.nome as municipio,
	uf.nome as estado,
	uf.sigla as uf
from cliente c
left join profissao p 		on c.idprofissao = p.idprofissao
left join nacionalidade n 	on c.idnacionalidade = n.idnacionalidade
left join complemento comp	on c.idcomplemento = comp.idcomplemento
left join bairro b			on c.idbairro = b.idbairro
left join municipio m 		on c.idmunicipio = m.idmunicipio
left join uf		 		on m.iduf = uf.iduf;

-- 13.2. O nome do produto, o valor e o nome do fornecedor.
select
	produto.nome,
	produto.valor,
	fornecedor.nome as fornecedor
from produto 
left join fornecedor on produto.idfornecedor = fornecedor.idfornecedor;

-- 13.3. O nome da transportadora e o município.
select 
	transportadora.nome,
	municipio.nome as municipio
from transportadora
left join municipio on transportadora.idmunicipio = municipio.idmunicipio;

-- 13.4. A data do pedido, o valor, o nome do cliente, o nome da transportadora e o nome do vendedor.
select 
	pedido.data_pedido,
	pedido.valor,
	cliente.nome as cliente,
	transportadora.nome as transportadora,
	vendedor.nome as vendedor
from pedido
left join cliente 		 on cliente.idcliente = pedido.idcliente
left join transportadora on pedido.idtransportadora = transportadora.idtransportadora
left join vendedor		 on vendedor.idvendedor = pedido.idvendedor;

-- 13.5. O nome do produto, a quantidade e o valor unitário dos produtos do pedido.
select
	produto.nome as produto,
	pedido_produto.quantidade,
	pedido_produto.valor_unitario
from pedido_produto
left join produto on produto.idproduto = pedido_produto.idproduto;

-- 13.6. O nome dos clientes e a data do pedido dos clientes que fizeram algum pedido (ordenado pelo nome do cliente).
-- inner join: só entram clientes com pelo menos um pedido correspondente
select
	cliente.nome as cliente,
	pedido.data_pedido
from cliente
inner join pedido on pedido.idcliente = cliente.idcliente
order by cliente.nome;

-- 13.7. O nome dos clientes e a data do pedido de todos os clientes, independente se tenham feito pedido (ordenado pelo nome do cliente).
-- left join a partir de cliente: preserva quem não tem pedido (data_pedido vem nula)
select
	cliente.nome as cliente,
	pedido.data_pedido
from cliente
left join pedido on pedido.idcliente = cliente.idcliente
order by cliente.nome;

-- 13.8. O nome da cidade e a quantidade de clientes que moram naquela cidade.
select 
	municipio.nome as cidade,
	count(cliente.idcliente) as quantidade
from cliente
left join municipio on cliente.idmunicipio = municipio.idmunicipio
group by cidade;

-- 13.9. O nome do fornecedor e a quantidade de produtos de cada fornecedor.
-- quantidade de itens do catálogo por fornecedor, não quantidade vendida em pedidos
select 
	fornecedor.nome as fornecedor,
	count(produto.idproduto) as quantidade_produtos
from produto
left join fornecedor on fornecedor.idfornecedor = produto.idfornecedor
group by fornecedor.nome;

-- 13.10. O nome do cliente e o somatório do valor do pedido (agrupado por cliente).
select 
	cliente.nome,
	sum(pedido.valor) as total_pedido
from cliente
join pedido on cliente.idcliente = pedido.idcliente
group by cliente.nome;

-- 13.11. O nome do vendedor e o somatório do valor do pedido (agrupado por vendedor).
select
	vendedor.nome,
	sum(pedido.valor) as total_vendas
from vendedor
join pedido on pedido.idvendedor = vendedor.idvendedor
group by vendedor.nome;

-- 13.12. O nome da transportadora e o somatório do valor do pedido (agrupado por transportadora).
select 
	transportadora.nome,
	sum(pedido.valor) as valor_total
from transportadora
join pedido on pedido.idtransportadora = transportadora.idtransportadora
group by transportadora.nome;

-- 13.13. O nome do cliente e a quantidade de pedidos de cada um (agrupado por cliente).
select
	cliente.nome,
	count(pedido.idpedido) as total
from cliente
join pedido on pedido.idcliente = cliente.idcliente
group by cliente.nome;

-- 13.14. O nome do produto e a quantidade vendida (agrupado por produto).
select 
	produto.nome,
	sum(pedido_produto.quantidade) as quantidade_total
from pedido_produto
left join produto on produto.idproduto = pedido_produto.idproduto
group by produto.nome;

-- 13.15. A data do pedido e o somatório do valor dos produtos do pedido (agrupado pela data do pedido).
select
	pedido.data_pedido,
	sum(pedido_produto.valor_unitario) as total
from pedido
left join pedido_produto on pedido_produto.idpedido = pedido.idpedido
group by pedido.data_pedido;

-- 13.16. A data do pedido e a quantidade de produtos do pedido (agrupado pela data do pedido).
select
	pedido.data_pedido,
	sum(pedido_produto.quantidade) as total
from pedido
left join pedido_produto on pedido_produto.idpedido = pedido.idpedido
group by pedido.data_pedido;