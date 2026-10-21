-- 2#
create table editora (
ideditora int generated always as identity,
nome varchar(50) not null,

constraint pk_editora_ideditora primary key (ideditora),
constraint un_editora_nome unique (nome)
);

-- 3#
insert into editora (nome) 
	values 
		('Bookman'),
		('Edgard Blusher'),
		('Nova Terra'),
		('Brasport');
-- 4#
create table categoria (
    idcategoria int generated always as identity,
    nome varchar(50) not null,

    constraint pk_categoria_idcategoria primary key (idcategoria),
    constraint un_categoria_nome unique (nome)
);

-- 5#
insert into categoria (nome)
values
	('Banco de Dados'),
	('HTML'),
	('Java'),
	('PHP');

-- 6#
create table autor (
	idautor int generated always as identity,
	nome varchar(50) not null,

	constraint pk_autor_idautor primary key (idautor)
);

-- 7#
insert into autor (nome)
values
	('Waldemar Setzer'),
	('Flávio Soares'),
	('John Watson'),
	('Rui Rossi dos Santos'),
	('Antonio Pereira de Resende'),
	('Claudiney Calixto Lima'),
	('Evandro Carlos Teruel'),
	('Ian Graham'),
	('Fabrício Xavier'),
	('Pablo Dalloglio');
