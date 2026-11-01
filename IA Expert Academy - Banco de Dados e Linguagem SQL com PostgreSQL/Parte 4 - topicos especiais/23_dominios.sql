/*
23. Domínios
Pré-requisito: tabelas dos exercícios anteriores, incluindo bairro_auditoria
e pedidos_apagados (exercício 22).
*/

-- 23.1. Criação dos domínios (exemplo guiado em aula)

-- 23.1.1. Identificadores
create domain idcurto as smallint;
create domain idmedio as integer;
create domain idlongo as bigint;

-- 23.1.2. Caracteres
create domain sigla as char(3);
create domain codigo as varchar(10);
create domain nome_curto as varchar(15);
create domain nome_medio as varchar(50);
create domain nome_longo as varchar(70);

-- 23.1.3. Data e hora
create domain data as date;
create domain hora as time;
create domain data_hora as timestamp;

-- 23.1.4. Numéricos
-- moeda usa numeric(12,2), a mesma precisão já adotada nas colunas de valor
-- (a aula usa numeric(10,2); mantive 12,2 para não reduzir a precisão existente)
create domain moeda as numeric(12,2);
create domain float_curto as numeric(6,2);
create domain float_medio as numeric(10,2);
create domain float_longo as numeric(15,2);


-- 23.2. Aplicando um domínio em bairro (exemplo guiado em aula)

-- 23.2.1. e 23.2.2.
-- Sem o drop, o banco recusa com "cannot alter type of a column used by a view or rule",
-- porque vw_cliente_dados usa bairro.nome
drop view if exists vw_cliente_dados;

alter table bairro alter column nome type nome_medio;


-- 23.3. Domínios complementares

-- 23.3.1.
create domain documento as varchar(15);

-- 23.3.2.
create domain tipo as char(1);

-- 23.3.3.
create domain texto as text;

-- 23.3.4.
create domain quantidade as smallint;


-- 23.4. Associando os campos aos domínios (chaves primárias ficam como estão)

/*
Remove todas as views antes das alterações: qualquer view que use uma coluna
alterada bloquearia o alter table. Todas são recriadas no item 23.5.
(if exists evita erro caso alguma já tenha sido removida)
*/
drop view if exists cliente_profissao;
drop view if exists vw_cliente_dados;
drop view if exists vw_municipio_uf;
drop view if exists vw_produto_fornecedor;
drop view if exists vw_transportadora_uf;
drop view if exists vw_dados_pedido;
drop view if exists vw_produto_pedido;

-- 23.4.1. bairro_auditoria
alter table bairro_auditoria alter column idbairro type idmedio;
alter table bairro_auditoria alter column data_criacao type data_hora;

-- 23.4.2. cliente
alter table cliente alter column nome type nome_longo;
-- char(11) -> varchar(15): o banco remove os espaços de preenchimento do char na conversão
alter table cliente alter column cpf type documento;
alter table cliente alter column rg type documento;
alter table cliente alter column data_nascimento type data;
alter table cliente alter column genero type tipo;
alter table cliente alter column logradouro type nome_longo;
alter table cliente alter column numero type nome_curto;
-- o domínio texto foi criado na aula justamente para campos de texto livre como este
alter table cliente alter column observacoes type texto;
alter table cliente alter column idprofissao type idmedio;
alter table cliente alter column idnacionalidade type idmedio;
alter table cliente alter column idcomplemento type idmedio;
alter table cliente alter column idbairro type idmedio;
alter table cliente alter column idmunicipio type idmedio;

-- 23.4.3. complemento
alter table complemento alter column nome type nome_medio;

-- 23.4.4. fornecedor
alter table fornecedor alter column nome type nome_medio;

-- 23.4.5. municipio
alter table municipio alter column nome type nome_medio;
alter table municipio alter column iduf type idmedio;

-- 23.4.6. nacionalidade
alter table nacionalidade alter column nome type nome_medio;

-- 23.4.7. pedido
/*
Pedido é tabela de movimentação, então o identificador passa a idlongo (bigint).
O default (nextval da sequence) é preservado na troca de tipo; o que a aula
recomenda conferir é justamente esse default, não o tipo em si.
*/
alter table pedido alter column idpedido type idlongo;
alter table pedido alter column idcliente type idmedio;
alter table pedido alter column idtransportadora type idmedio;
alter table pedido alter column idvendedor type idmedio;
alter table pedido alter column data_pedido type data;
alter table pedido alter column valor type moeda;

-- 23.4.8. pedido_produto
-- idpedido acompanha o tipo da chave primária de pedido (idlongo)
alter table pedido_produto alter column idpedido type idlongo;
alter table pedido_produto alter column idproduto type idmedio;
alter table pedido_produto alter column quantidade type quantidade;
alter table pedido_produto alter column valor_unitario type moeda;

-- 23.4.9. pedidos_apagados
alter table pedidos_apagados alter column idpedido type idlongo;
alter table pedidos_apagados alter column idcliente type idmedio;
alter table pedidos_apagados alter column idtransportadora type idmedio;
alter table pedidos_apagados alter column idvendedor type idmedio;
alter table pedidos_apagados alter column data_pedido type data;
alter table pedidos_apagados alter column valor type moeda;
alter table pedidos_apagados alter column data_exclusao type data_hora;

-- 23.4.10. produto
alter table produto alter column idfornecedor type idmedio;
alter table produto alter column nome type nome_medio;
alter table produto alter column valor type moeda;

-- 23.4.11. profissao
alter table profissao alter column nome type nome_medio;

-- 23.4.12. transportadora
alter table transportadora alter column idmunicipio type idmedio;
alter table transportadora alter column nome type nome_medio;
alter table transportadora alter column logradouro type nome_longo;
alter table transportadora alter column numero type nome_curto;

-- 23.4.13. uf
alter table uf alter column nome type nome_medio;
-- sigla é char(3) na aula: as siglas de 2 letras passam a ter 1 espaço de preenchimento (inofensivo em char)
alter table uf alter column sigla type sigla;

-- 23.4.14. vendedor
alter table vendedor alter column nome type nome_medio;

-- Conferência: colunas associadas a domínios
select
	table_name,
	column_name,
	data_type,
	domain_name
from
	information_schema.columns
where
	table_schema = 'public'
	and domain_name is not null
order by
	table_name,
	ordinal_position;


-- 23.5. Recriando as views

-- cliente_profissao (exemplo da aula de views)
create view cliente_profissao as
select
	cln.nome as cliente,
	cln.cpf,
	prf.nome as profissao
from
	cliente cln
left outer join
	profissao prf on cln.idprofissao = prf.idprofissao;

-- 16.1. vw_cliente_dados
create view vw_cliente_dados as
select
	cln.nome as cliente,
	prf.nome as profissao,
	ncn.nome as nacionalidade,
	cmp.nome as complemento,
	mnc.nome as municipio,
	uf.nome as unidade_federacao,
	brr.nome as bairro,
	cln.cpf,
	cln.rg,
	cln.data_nascimento,
	-- 'Feminimo' no gabarito do professor é erro de digitação
	case cln.genero
		when 'M' then 'Masculino'
		when 'F' then 'Feminino'
	end as genero,
	cln.logradouro,
	cln.numero,
	cln.observacoes
from
	cliente cln
left outer join
	profissao prf on cln.idprofissao = prf.idprofissao
left outer join
	nacionalidade ncn on cln.idnacionalidade = ncn.idnacionalidade
left outer join
	complemento cmp on cln.idcomplemento = cmp.idcomplemento
left outer join
	municipio mnc on cln.idmunicipio = mnc.idmunicipio
left outer join
	uf on mnc.iduf = uf.iduf
left outer join
	bairro brr on cln.idbairro = brr.idbairro;

-- 16.2. vw_municipio_uf
create view vw_municipio_uf as
select
	mnc.nome as municipio,
	uf.nome as unidade_federacao,
	uf.sigla
from
	municipio mnc
left outer join
	uf on mnc.iduf = uf.iduf;

-- 16.3. vw_produto_fornecedor
create view vw_produto_fornecedor as
select
	prd.nome as produto,
	prd.valor,
	frn.nome as fornecedor
from
	produto prd
left outer join
	fornecedor frn on prd.idfornecedor = frn.idfornecedor;

-- 16.4. vw_transportadora_uf
create view vw_transportadora_uf as
select
	trn.nome as transportadora,
	trn.logradouro,
	trn.numero,
	uf.nome as unidade_federacao,
	uf.sigla
from
	transportadora trn
left outer join
	municipio mnc on trn.idmunicipio = mnc.idmunicipio
left outer join
	uf on mnc.iduf = uf.iduf;

-- 16.5. vw_dados_pedido
create view vw_dados_pedido as
select
	pdd.data_pedido,
	pdd.valor,
	trn.nome as transportadora,
	cln.nome as cliente,
	vnd.nome as vendedor
from
	pedido pdd
left outer join
	transportadora trn on pdd.idtransportadora = trn.idtransportadora
left outer join
	cliente cln on pdd.idcliente = cln.idcliente
left outer join
	vendedor vnd on pdd.idvendedor = vnd.idvendedor;

-- 16.6. vw_produto_pedido
create view vw_produto_pedido as
select
	prd.nome as produto,
	pdp.quantidade,
	pdp.valor_unitario,
	pdp.quantidade * pdp.valor_unitario as valor_total
from
	pedido_produto pdp
left outer join
	produto prd on pdp.idproduto = prd.idproduto;

-- Conferência das views
select * from cliente_profissao;
select * from vw_cliente_dados;
select * from vw_municipio_uf;
select * from vw_produto_fornecedor;
select * from vw_transportadora_uf;
select * from vw_dados_pedido;
select * from vw_produto_pedido;