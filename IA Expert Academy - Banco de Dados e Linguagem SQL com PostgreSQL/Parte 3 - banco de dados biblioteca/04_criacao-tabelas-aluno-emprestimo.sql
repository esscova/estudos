-- 12# 
create table aluno (
	idaluno int not null generated always as identity,
	nome varchar(50) not null,

	constraint pk_aluno_idaluno primary key(idaluno)
);

-- 13#
-- Mario João Paulo Pedro Maria
insert into aluno (nome) 
values 
	('Mario'),
	('João'),
	('Paulo'),
	('Pedro'),
	('Maria')
;

-- 14#
create table emprestimo (
	idemprestimo int not null generated always as identity,
	idaluno int not null, --fk
	data_emprestimo date not null default current_date ,
	data_devolucao date not null,
	valor numeric(10,2) not null,
	devolvido char not null,

	constraint pk_emprestimo_idemprestimo primary key (idemprestimo),
	constraint fk_emprestimo_idaluno foreign key (idaluno) references aluno (idaluno)
);

-- 15#
-- mario::1 joao::2 paulo::3 pedro::4
insert into emprestimo (idaluno, data_emprestimo, data_devolucao, valor, devolvido)
values
	(1, '2012-05-02', '2012-05-12', 10.00, 'S'),
	(1, '2012-04-23', '2012-05-03', 5.00, 'N'),
	(2, '2012-05-10', '2012-05-20', 12.00, 'N'),
	(3, '2012-05-10', '2012-05-20', 8.00, 'S'),
	(4, '2012-05-05', '2012-05-15', 15.00, 'N'),
	(4, '2012-05-07', '2012-05-17', 20.00, 'S'),
	(4, '2012-05-08', '2012-05-18', 5.00, 'S')
;

-- 16#
create table emprestimo_livro(
	idemprestimo int not null, -- fk
	idlivro int not null, -- fk

	constraint pk_emprestimo_livro_idemprestimo_idlivro  primary key (idemprestimo, idlivro),
	constraint fk_emprestimo_livro_idemprestimo foreign key (idemprestimo) references emprestimo (idemprestimo),
	constraint fk_emprestimo_livro_idlivro foreign key (idlivro) references livro (idlivro)
);

-- 17#
-- Ambiguidade do enunciado :: "primeiro/segundo" empréstimo do Mario não informa IDs, e as datas
-- divergem da ordem da tabela do ex. 15 (02/05/2012 foi inserido antes de 23/04/2012).
-- Decisão :: segue a ordem de registro (idemprestimo), conforme o gabarito do professor.
-- Mario :: idemprestimo 1 (02/05/2012) = primeiro, idemprestimo 2 (23/04/2012) = segundo.
-- Pedro não é afetado (ordem de registro e cronológica coincidem: 5, 6, 7).
-- IDs de livro no gabarito começam em 6 (sequence consumida em testes); aqui começam em 1.

insert into emprestimo_livro (idemprestimo, idlivro)
values
	(1,1),
	(2,4),
	(2,3),
	(3,2),
	(3,7),
	(4,5),
	(5,4),
	(6,6),
	(6,1),
	(7,8)
;