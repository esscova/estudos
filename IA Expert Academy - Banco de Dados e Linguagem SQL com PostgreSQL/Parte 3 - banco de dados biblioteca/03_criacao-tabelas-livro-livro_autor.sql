-- 8#
create table livro (
	idlivro int generated always as identity,
	ideditora int not null,
	idcategoria int not null,
	nome varchar(100) not null,

	constraint pk_livro_idlivro primary key (idlivro),
	constraint fk_livro_ideditora foreign key (ideditora) references editora (ideditora),
	constraint fk_livro_idcategoria foreign key (idcategoria) references categoria (idcategoria),
	constraint un_livro_nome unique (nome)
);

-- 9#
-- editora :: 1 Bookman, 2 Edgard Blusher, 3 Nova Terra, 4 Brasport
-- categoria :: 1 Banco de Dados, 2 HTML, 3 Java, 4 PHP
insert into livro (ideditora, idcategoria, nome)
values
	(2, 1, 'Banco de Dados – 1 Edição'),
	(1, 1, 'Oracle DataBase 11G Administração'),
	(3, 3, 'Programação de Computadores em Java'),
	(4, 3, 'Programação Orientada a Aspectos em Java'),
	(4, 2, 'HTML5 – Guia Prático'),
	(3, 2, 'XHTML: Guia de Referência para Desenvolvimento na Web'),
	(1, 4, 'PHP para Desenvolvimento Profissional'),
	(2, 4, 'PHP com Programação Orientada a Objetos');

-- 10#
create table livro_autor (
	idlivro int not null,
	idautor int not null,

	constraint pk_livro_autor_idlivro_idautor primary key (idlivro, idautor),
	constraint fk_livro_autor_idlivro foreign key (idlivro) references livro (idlivro),
	constraint fk_livro_autor_idautor foreign key (idautor) references autor (idautor)
);

-- 11#
-- livro :: 1 Banco de Dados – 1 Edição, 2 Oracle, 3 Java, 4 Aspectos, 5 HTML5, 6 XHTML, 7 PHP Prof., 8 PHP POO
-- autor :: 1 Waldemar, 2 Flávio, 3 John, 4 Rui, 5 Antonio, 6 Claudiney, 7 Evandro, 8 Ian, 9 Fabrício, 10 Pablo
insert into livro_autor (idlivro, idautor)
values
	(1, 1),
	(1, 2),
	(2, 3),
	(3, 4),
	(4, 5),
	(4, 6),
	(5, 7),
	(6, 8),
	(7, 9),
	(8, 10);