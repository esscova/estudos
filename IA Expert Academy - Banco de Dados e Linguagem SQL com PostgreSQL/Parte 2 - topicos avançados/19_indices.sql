/* 19. Índices */

-- 19.1. Exemplo guiado em aula: criar um índice na tabela cliente.
    -- 19.1.1. Crie um índice para o campo nome da tabela cliente.
create index idx_cliente_nome
	on cliente(nome);


-- 19.2. Adicione índices nas seguintes tabelas e campos.
    -- 19.2.1. pedido: data_pedido.
create index idx_pedido_data
	on pedido(data_pedido);

    -- 19.2.2. produto: nome.
create index idx_produto_nome
	on produto(nome);