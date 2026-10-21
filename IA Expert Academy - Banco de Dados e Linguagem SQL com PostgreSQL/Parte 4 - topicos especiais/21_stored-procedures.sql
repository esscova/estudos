/*
	21. Stored procedures
*/

-- 21.1. Exemplo guiado em aula: procedure de inserção na tabela bairro
-- 21.1.1. Criar a procedure insere_bairro
create or replace procedure insere_bairro(p_nome varchar) language plpgsql as
$$
begin
	if p_nome is null or trim(p_nome) = '' then
		raise exception 'O nome do bairro é obrigatório e não pode estar vazio.';
	end if;
	insert into bairro (nome) values (p_nome);
	raise notice 'Bairro "%" cadastrado com sucesso.', p_nome;
end;
$$;

-- 21.1.2. Executar a procedure com o nome "Teste procedure"
call insere_bairro('Teste procedure');

-- 21.1.3. Conferir o registro inserido
select * from bairro;

-- 21.2. Procedure de reajuste de preço de um produto (ID + percentual)
-- percentual em pontos percentuais (10 = 10%)
create or replace procedure reajusta_preco(idx int, percentual numeric) language plpgsql as
$$
begin
	update produto
	set valor = valor + (valor * percentual / 100)
	where idproduto = idx;
end;
$$;

-- 21.2.1. Executar a procedure
call reajusta_preco(6, 10);

-- 21.2.2. Conferir o reajuste
select * from produto where idproduto = 6;

-- 21.3. Procedure de exclusão de um produto (ID)
create or replace procedure excluir_produto(idx int) language plpgsql as
$$
declare linhas_afetadas int;
begin
	delete from produto
	where idproduto = idx;

	get diagnostics linhas_afetadas = row_count;
	if linhas_afetadas = 0 then
		raise exception 'Nenhum produto encontrado com id: %.', idx;
	else 
		raise notice 'Produto com id % deletado com sucesso.', idx;
	end if;
end;
$$;

-- 21.3.1. Executar a procedure
call excluir_produto(8);

-- 21.3.2. Conferir a exclusão
select * from produto;