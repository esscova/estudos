/**
	Subconsultas
**/

-- 15.1. O nome dos clientes que moram na mesma cidade do cliente Manoel, excluindo o próprio Manoel do resultado.
select
	nome,
	idmunicipio
from
	cliente
where
	idmunicipio = (select idmunicipio from cliente where nome = 'Manoel')
and
	idcliente <> 1;

-- 15.2. A data e o valor dos pedidos cujo valor seja menor que a média do valor de todos os pedidos.
select data_pedido, valor
from pedido
where valor < (select avg(valor) from pedido);

-- 15.3. A data, o valor, o nome do cliente e o nome do vendedor dos pedidos cuja soma das quantidades de produtos seja igual ou superior a 2.
select
	pdd.data_pedido,
	pdd.valor,
	cln.nome as cliente,
	vnd.nome as vendedor,
	(select sum(quantidade) from pedido_produto pdp where pdp.idpedido = pdd.idpedido)
from
	pedido pdd
left outer join
	cliente cln on pdd.idcliente = cln.idcliente
left outer join
	vendedor vnd on pdd.idvendedor = vnd.idvendedor
where
	(select sum(quantidade) from pedido_produto pdp where pdp.idpedido = pdd.idpedido) >= 2;


-- 15.4. O nome dos clientes que moram na mesma cidade da transportadora "BS. Transportes". 
-- transp::1 muni::9

select
	nome,
	idmunicipio
from
	cliente
where
	idmunicipio = (select idmunicipio from transportadora where nome = 'BS. Transportes');

-- 15.5. O nome do cliente e o município dos clientes que moram na mesma cidade de qualquer uma das transportadoras cadastradas.
select
	nome,
	idmunicipio
from
	cliente
where 
	idmunicipio in (select idmunicipio from transportadora);

-- 15.6. Reajuste em 5% o valor dos pedidos cujo somatório dos valores unitários dos produtos daquele pedido seja maior que a média dos valores unitários de todos os produtos vendidos, considerando todos os pedidos.
update
	pedido
set
	valor = valor + ((valor * 5) / 100)
where
	(select sum(pdp.valor_unitario) from pedido_produto pdp where pdp.idpedido = pedido.idpedido)
	> (select avg(valor_unitario) from pedido_produto);

-- 15.7. O nome de todos os clientes e a quantidade de pedidos feitos por cada um, incluindo os clientes que não fizeram nenhum pedido.
select
	cln.nome,
	(select count(idpedido) from pedido pdd where pdd.idcliente = cln.idcliente) as total
from
	cliente cln;

-- 15.8. Para revisar, refaça o exercício anterior (15.7) utilizando GROUP BY, mostrando somente os clientes que fizeram pelo menos um pedido.
select
	cln.nome as cliente,
	count(pdd.idpedido) as total
from
	pedido pdd
left outer join
	cliente cln on pdd.idcliente = cln.idcliente
group by
	cln.nome;