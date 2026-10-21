/*
18. Valores default
*/

-- 18.1. Exemplo guiado: valores default na tabela pedido

-- 18.1.1. Defina a data atual como valor default de `data_pedido`.
alter table pedido alter column data_pedido set default current_date;

-- 18.1.2. Defina o valor 0 como default de `valor`.
alter table pedido alter column valor set default 0;

-- 18.1.3. Teste inserindo um pedido informando somente o cliente e o vendedor, e confira os valores gerados.
-- 18.1.3.01
insert into pedido (idcliente, idvendedor) values (1,2);

-- 18.1.3.02
select * from pedido;

-- 18.1.4. Teste inserindo um pedido informando todos os campos, e confira que os valores informados prevalecem sobre os defaults.
-- 18.1.4.01
insert into 
	pedido (data_pedido, valor, idcliente, idtransportadora, idvendedor) 
values 
	('2023-09-01', 20, 1, 2, 1);

-- 18.1.4.02
select * from pedido;

/*
	linhas 16 e 17 foram testes de inserção.
*/

-- 18.2. Valores default na tabela pedido_produto

-- 18.2.1. `quantidade` com o valor 1.
alter table pedido_produto alter column quantidade set default 1;

-- 18.2.2. `valor_unitario` com o valor 0.
alter table pedido_produto alter column valor_unitario set default 0;

-- 18.2.3. Teste inserindo um item informando somente o pedido e o produto, e outro informando também a quantidade e o valor unitário.
-- 18.2.3.01
insert into pedido_produto (idpedido, idproduto) values (1, 3);

-- 18.2.3.02
insert into pedido_produto (idpedido, idproduto, quantidade, valor_unitario)
values (1, 4, 3, 4);

-- 18.2.3.03
select * from pedido_produto where idpedido = 1;

-- 18.3. Valor default na tabela produto
-- 18.3.1. `valor` com o valor 0.
alter table produto alter column valor set default 0;

-- 18.3.2. Teste inserindo um produto sem informar o valor, e outro informando o valor.
-- 18.3.2.01
insert into produto (idfornecedor, nome) values (1, 'Teste produto');

-- 18.3.2.02
insert into produto (idfornecedor, nome, valor) values (1, 'Teste produto 2', 555);

-- 18.3.2.03
select * from produto order by idproduto;

/*
	Registros de teste deste exercício (mantidos na base):
	- pedido: idpedido 16 e 17 (18.1)
	- pedido_produto: itens (1, 3) e (1, 4) (18.2)
	- produto: nomes 'Teste produto' e 'Teste produto 2' (18.3)
	O valor do pedido 1 não bate com a soma dos itens por causa dos itens de teste.
*/