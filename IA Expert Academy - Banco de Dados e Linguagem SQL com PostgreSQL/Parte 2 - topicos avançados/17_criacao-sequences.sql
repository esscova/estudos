/*
	17. Sequences e autoincremento
*/

/*
17.1. Exemplo guiado em aula: configurar o autoincremento da tabela `bairro`.
*/

-- 17.1.1. Consulte o próximo ID livre da tabela (maior ID existente mais um).
select max(idbairro) + 1 from bairro; --5

-- 17.1.2. Crie uma sequence para a tabela, com valor inicial igual ao ID livre encontrado.
create sequence sq_bairro_id minvalue 5;

-- 17.1.3. Defina a sequence como valor padrão da coluna de ID da tabela.
alter table bairro alter idbairro set default nextval('sq_bairro_id');

-- 17.1.4. Vincule a sequence à coluna de ID, para que seja removida automaticamente
--         caso a coluna ou a tabela seja apagada.

alter sequence sq_bairro_id owned by bairro.idbairro;

-- 17.1.5. Teste inserindo dois bairros sem informar o ID e confira os valores gerados.
insert into bairro (nome) values ('teste 1');
insert into bairro (nome) values ('teste 2');

select * from bairro;

/*
17.2. Repita o procedimento do item 17.1 para as demais tabelas da base, testando
cada uma com uma inserção sem informar o ID.
*/

-- 17.2.1. cliente
select max(idcliente)+ 1 from cliente; --18
create sequence sq_cliente_id minvalue 18;
alter table cliente alter idcliente set default nextval('sq_cliente_id');
alter sequence sq_cliente_id owned by cliente.idcliente;

-- 17.2.2. complemento
select max(idcomplemento) + 1 from complemento; --3
create sequence sq_complemento_id minvalue 3;
alter table complemento alter idcomplemento set default nextval('sq_complemento_id');
alter sequence sq_complemento_id owned by complemento.idcomplemento;

-- 17.2.3. fornecedor
select max(idfornecedor) + 1 from fornecedor; --4
create sequence sq_fornecedor_id minvalue 4;
alter table fornecedor alter idfornecedor set default nextval('sq_fornecedor_id');
alter sequence sq_fornecedor_id owned by fornecedor.idfornecedor;

-- 17.2.4. municipio
select max(idmunicipio) + 1 from municipio; --11
create sequence sq_municipio_id minvalue 11;
alter table municipio alter idmunicipio set default nextval('sq_municipio_id');
alter sequence sq_municipio_id owned by municipio.idmunicipio;

-- 17.2.5. nacionalidade
select max(idnacionalidade) + 1 from nacionalidade; --5
create sequence sq_nacionalidade_id minvalue 5;
alter table nacionalidade alter idnacionalidade set default nextval('sq_nacionalidade_id');
alter sequence sq_nacionalidade_id owned by nacionalidade.idnacionalidade;

-- 17.2.6. pedido
select max(idpedido) + 1 from pedido; --16
create sequence sq_pedido_id minvalue 16;
alter table pedido alter idpedido set default nextval('sq_pedido_id');
alter sequence sq_pedido_id owned by pedido.idpedido;

-- 17.2.7. produto
select max(idproduto) + 1 from produto; --8
create sequence sq_produto_id minvalue 8;
alter table produto alter idproduto set default nextval('sq_produto_id');
alter sequence sq_produto_id owned by produto.idproduto;

-- 17.2.8. profissao
select max(idprofissao) + 1 from profissao; -- 6
create sequence sq_profissao_id minvalue 6;
alter table profissao alter idprofissao set default nextval('sq_profissao_id');
alter sequence sq_profissao_id owned by profissao.idprofissao;

-- 17.2.9. transportadora
select max(idtransportadora) + 1 from transportadora; --3
create sequence sq_transportadora_id minvalue 3;
alter table transportadora alter idtransportadora set default nextval('sq_transportadora_id');
alter sequence sq_transportadora_id owned by transportadora.idtransportadora;

-- 17.2.10. uf
-- obs: a tabela uf já contém todos os estados, então o uso prático da sequence é improvável;
-- criada mesmo assim por constar no enunciado.
select max(iduf) + 1 from uf; --28
create sequence sq_uf_id minvalue 28;
alter table uf alter iduf set default nextval('sq_uf_id');
alter sequence sq_uf_id owned by uf.iduf;

-- 17.2.11. vendedor
select max(idvendedor) + 1 from vendedor; --9
create sequence sq_vendedor_id minvalue 9;
alter table vendedor alter idvendedor set default nextval('sq_vendedor_id');
alter sequence sq_vendedor_id owned by vendedor.idvendedor;

-- verificar sequencias criadas
select table_name, column_name, column_default
from information_schema.columns
where column_default like 'nextval%'
order by table_name;

/*
17.3. Verifique se a tabela `pedido_produto` precisa de sequence.
*/

select * from pedido_produto;
-- pedido_produto não precisa de sequence: sua chave primária é composta por idpedido e
-- idproduto, ambos chaves estrangeiras cujos valores já vêm de pedido e produto.
-- Não existe um ID próprio para gerar.
