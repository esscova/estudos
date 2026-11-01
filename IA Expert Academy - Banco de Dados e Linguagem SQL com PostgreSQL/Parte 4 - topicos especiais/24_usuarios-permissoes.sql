/*
24. Usuários e permissões
Pré-requisito: views vw_cliente_dados, vw_dados_pedido e vw_produto_fornecedor criadas
(exercício 23.5), pois as permissões das views são concedidas aqui.
Senhas fracas abaixo servem somente para estudo.
*/

-- 24.1. Papéis gerente e estagiario (exemplo guiado em aula)

-- 24.1.1. Papéis (nascem sem nenhuma permissão)
create role gerente;
create role estagiario;

-- 24.1.2. Permissões do gerente nas tabelas da base
grant select, insert, update, delete
on bairro, cliente, complemento, fornecedor, municipio, nacionalidade,
   pedido, pedido_produto, produto, profissao, transportadora, uf, vendedor
to gerente with grant option;

/*
As funções de trigger rodam com as permissões de quem dispara a operação.
Sem insert nas tabelas de auditoria, inserir em bairro ou excluir de pedido
falharia para o gerente com "permission denied" (as triggers dos exercícios 21 e 22).
*/
grant select, insert on bairro_auditoria, pedidos_apagados to gerente;

-- 24.1.3. Sequences (autoincremento): select sozinho não basta, o insert precisa avançar a sequence
grant all on all sequences in schema public to gerente;
-- para retirar uma permissão, usa-se revoke:
-- revoke delete on cliente from gerente;

-- 24.1.4. Permissões do estagiario: somente consulta nas duas views
-- A view é executada com as permissões do seu dono, então o estagiário não precisa de acesso às tabelas
grant select on vw_cliente_dados, vw_dados_pedido to estagiario;

-- 24.1.5. Usuários associados aos papéis
create role maria login password '123' in role gerente;
create role pedro login password '321' in role estagiario;

/*
24.1.6. Testes como maria (na aula: nova conexão no pgAdmin com o usuário maria).
Também é possível testar na mesma sessão do administrador com set role:

set role maria;
select * from cliente;                                   -- ok
insert into cliente (nome) values ('Teste permissão');   -- ok
delete from cliente where nome = 'Teste permissão';      -- ok
select * from vw_cliente_dados;                             -- erro esperado: permission denied for view vw_cliente_dados
reset role;
*/

/*
24.1.7. Testes como pedro:

set role pedro;
select * from cliente;                       -- erro esperado: permission denied for table cliente
select * from bairro;                        -- erro esperado: permission denied for table bairro
insert into bairro (nome) values ('Teste');  -- erro esperado: permission denied for table bairro
select * from vw_cliente_dados;                 -- ok
select * from vw_dados_pedido;                  -- ok
select * from vw_produto_fornecedor;            -- erro esperado: permission denied for view vw_produto_fornecedor
reset role;
*/


-- 24.2. Papel atendente

-- 24.2.1. Novo papel
create role atendente;

-- 24.2.2. Somente select e insert em pedido e pedido_produto; todo o resto fica bloqueado
-- Sem "with grant option": o atendente não deve repassar permissões a ninguém
-- (o gabarito do professor usa a opção, o que foge do "restante bloqueado")
grant select, insert on pedido, pedido_produto to atendente;

/*
pedido tem autoincremento, e o insert precisa da sequence sq_pedido_id.
usage basta (permite nextval e currval); pedido_produto tem chave composta, não tem sequence.
As chaves estrangeiras (cliente, vendedor, transportadora) são verificadas com as permissões
do dono das tabelas, então o atendente não precisa de acesso a elas.
*/
grant usage on sequence sq_pedido_id to atendente;

-- 24.2.3. Novo usuário associado ao papel
create role joao login password '123' in role atendente;

/*
24.2.4. Testes como joao:

set role joao;
select current_user;                                        -- joao

-- permitidos
insert into pedido (idcliente, idvendedor) values (1, 1);   -- data_pedido e valor entram pelos defaults
insert into pedido_produto (idpedido, idproduto) values (currval('sq_pedido_id'), 1);
select * from pedido;
select * from pedido_produto;

-- bloqueados (erro esperado: permission denied for table ...)
select * from cliente;
select * from produto;
update pedido set valor = 100 where idpedido = currval('sq_pedido_id');
delete from pedido where idpedido = currval('sq_pedido_id');
delete from pedido_produto where idpedido = currval('sq_pedido_id');
insert into bairro (nome) values ('Teste');

reset role;

-- Limpeza dos dados de teste (como administrador):
-- o delete em pedido aciona a trigger do exercício 22 e deixa uma linha em pedidos_apagados
-- delete from pedido_produto where idpedido = <id do pedido de teste>;
-- delete from pedido where idpedido = <id do pedido de teste>;
*/