/*
	Triggers
*/

-- 22.1. Exemplo guiado em aula: auditoria das inserções na tabela bairro.
-- 22.1.1. Tabela bairro_auditoria
create table bairro_auditoria (
	idbairro int not null,
	data_criacao timestamp not null
);

-- 22.1.2. Função bairro_log
create or replace function bairro_log() returns trigger language plpgsql as
$$
begin
	insert into bairro_auditoria (idbairro, data_criacao)
	values (new.idbairro, current_timestamp);
	return new;
end;
$$;

-- 22.1.3. Trigger log_bairro_trigger
create or replace trigger log_bairro_trigger 
after insert on bairro
for each row execute procedure bairro_log();

-- 22.1.4. Teste com a procedure do exercício 21 e conferência em bairro_auditoria
call insere_bairro('teste 10');
call insere_bairro('teste 100');
call insere_bairro('teste 1000');

select * from bairro;
select * from bairro_auditoria;

-- 22.2. Tabela pedidos_apagados
create table pedidos_apagados(
	idpedido int not null,
	idcliente int not null,
	idtransportadora int,
	idvendedor int not null,
	data_pedido date not null,
	valor numeric(12,2) not null,
	data_exclusao timestamp not null
);

-- 22.3. Trigger de auditoria de pedidos apagados
-- 22.3.1. Função pedido_log
create or replace function pedido_log() returns trigger language plpgsql as
$$
begin
	insert into pedidos_apagados(idpedido, idcliente, idtransportadora, idvendedor, data_pedido, valor, data_exclusao)
	values (old.idpedido, old.idcliente, old.idtransportadora, old.idvendedor, old.data_pedido, old.valor, current_timestamp);
	return old;
end;
$$;

-- 22.3.2. Trigger log_pedido_trigger
create or replace trigger log_pedido_trigger 
before delete on pedido
for each row execute procedure pedido_log();

-- 22.3.3. Teste: localizar pedido sem itens em pedido_produto, apagar e conferir pedidos_apagados
select * 
from pedido
where idpedido not in (
	select idpedido from pedido_produto
);
-- 16 17
delete from pedido where idpedido = 16;
delete from pedido where idpedido = 17;

select * from pedidos_apagados;