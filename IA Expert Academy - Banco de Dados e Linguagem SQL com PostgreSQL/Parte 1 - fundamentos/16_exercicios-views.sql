-- 16.1. O nome, a profissão, a nacionalidade, o complemento, o município, 
-- a unidade de federação, o bairro, o CPF, o RG, a data de nascimento, o gênero (mostrar "Masculino" ou "Feminino"), 
-- o logradouro, o número e as observações dos clientes.
create view vw_cliente_dados as
select
	cl.nome,
	pr.nome as profissao,
	nac.nome as nacionalidade,
	com.nome as complemento,
	mn.nome as municipio,
	uf.sigla as uf,
	br.nome as bairro,
	cl.cpf,
	cl.rg,
	cl.data_nascimento,
	case cl.genero
		when 'M' then 'Masculino'
		when 'F' then 'Feminino'
		else 'Não informado'
	end as genero,
	cl.logradouro,
	cl.numero,
	cl.observacoes
from 
	cliente cl
left join
	profissao pr on cl.idprofissao = pr.idprofissao
left join
	nacionalidade nac on cl.idnacionalidade = nac.idnacionalidade
left join
	complemento com on cl.idcomplemento = com.idcomplemento
left join 
	municipio mn on cl.idmunicipio = mn.idmunicipio
left join
	uf on uf.iduf = mn.iduf
left join 
	bairro br on cl.idbairro = br.idbairro;

-- 16.2. O nome do município, o nome do estado e a sigla da unidade da federação.
create view vw_municipio_uf as 
select 
	mn.nome as municipio,
	uf.nome as estado,
	uf.sigla as uf
from 
	municipio mn
left join
	uf on mn.iduf = uf.iduf;

-- 16.3. O nome do produto, o valor e o nome do fornecedor dos produtos.
create view vw_produto_fornecedor as
select 
	pr.nome, 
	pr.valor,
	f.nome as fornecedor
from
	produto pr
left join
	fornecedor f on f.idfornecedor = pr.idfornecedor;

-- 16.4. O nome da transportadora, o logradouro, o número, o nome da unidade de federação e a sigla da unidade de federação das transportadoras.
create view vw_transportadora_uf as
select
	t.nome as transportadora,
	t.logradouro,
	t.numero,
	uf.nome as estado,
	uf.sigla as uf
from
	transportadora t
left join
	municipio m on m.idmunicipio = t.idmunicipio
left join
	uf on uf.iduf = m.iduf;

-- 16.5. A data do pedido, o valor, o nome da transportadora, o nome do cliente e o nome do vendedor dos pedidos.
create view vw_dados_pedido as 
select
	pd.data_pedido,
	pd.valor,
	tr.nome as transportadora,
	cl.nome as cliente,
	v.nome as vendedor
from 
	pedido pd
left join
	transportadora tr on tr.idtransportadora = pd.idtransportadora
left join
	cliente cl on cl.idcliente = pd.idcliente
left join
	vendedor v on v.idvendedor = pd.idvendedor;

-- 16.6. O nome do produto, a quantidade, o valor unitário e o valor total dos produtos do pedido.
create view vw_produto_pedido as
select 
	pr.nome as produto,
	pp.quantidade,
	pp.valor_unitario,
	pp.quantidade * pp.valor_unitario as valor_total
from
	pedido_produto pp
left join
	produto pr on pr.idproduto = pp.idproduto;