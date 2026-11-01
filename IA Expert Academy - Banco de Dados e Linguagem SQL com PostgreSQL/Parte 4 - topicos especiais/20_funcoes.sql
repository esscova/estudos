-- 20.1.1. Consulte o valor dos pedidos concatenado com o símbolo "R$".
select concat('R$ ', round(valor, 2)) from pedido;

-- 20.1.2. Crie a função `formata_moeda`, que recebe um valor do tipo `numeric` e
-- retorna o texto formatado, com até 20 caracteres.
create or replace function formata_moeda(dado_valor numeric) returns varchar(20) language plpgsql as
$$
begin
	return concat('R$ ', round(dado_valor, 2));
end;
$$;

-- 20.1.3. Teste a função consultando o valor original e o valor formatado dos pedidos.
select
	valor,
	formata_moeda(valor)
from pedido;

-- 20.1.4. Repita o teste com a tabela `produto`.
select
	valor,
	formata_moeda(valor)
from produto;

 -- 20.2.1. Crie a função `get_nome_by_id`, 
 -- que recebe o ID de um cliente (parâmetro com nome diferente do campo da tabela)
 -- e retorna o nome do cliente, com até 50 caracteres. 
 -- A função deve guardar o nome encontrado em uma variável antes de devolvê-lo.

create or replace function get_nome_by_id (idx int) returns varchar (50) language plpgsql as
$$
declare r varchar(50);
begin
	select nome into r from cliente where idcliente = idx;
	return r;
end;
$$;

-- 20.2.2. Teste a função consultando a data, o valor, o ID do cliente e o nome
-- do cliente dos pedidos, sem usar `JOIN`.
select 
	data_pedido, 
	valor,
	idcliente,
	get_nome_by_id(idcliente) 
from pedido;

-- 20.3. Crie uma função que receba como parâmetro o ID do pedido 
-- e retorne o valor total deste pedido.
create or replace function get_valor_pedido(idx integer) returns numeric language plpgsql as
$$
begin
	return (select valor from pedido where idpedido = idx);
end;
$$;

select get_valor_pedido(idpedido) from pedido;
select get_valor_pedido(999);

-- 20.4. Crie uma função chamada "maior", que quando executada retorne o pedido com o maior valor.
create or replace function get_maior_pedido() returns int language plpgsql as
$$
begin
	return (select idpedido from pedido where valor = (select max(valor) from pedido));
end;
$$;

select get_maior_pedido();
