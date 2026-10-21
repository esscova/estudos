-- 33#
create view vw_livro_categoria_editora as
	select 
		l.nome as livro,
		c.nome as categoria,
		e.nome as editora
	from livro l
	left join categoria c on l.idcategoria = c.idcategoria
	left join editora e on l.ideditora = e.ideditora
;
select * from vw_livro_categoria_editora;

-- 34#
create view vw_livro_autor as 
	select l.nome as livro, a.nome as autor
	from livro_autor la
	left join livro l on la.idlivro = l.idlivro
	left join autor a on la.idautor = a.idautor
;

select * from vw_livro_autor;

-- 35# 
select nome from autor where nome = 'Ian Graham'; -- ::1

select l.nome as livro
from livro_autor la
left join livro l on l.idlivro = la.idlivro
where la.idautor in (select idautor from autor where nome = 'Ian Graham');

-- 36#
select 
	a.nome as aluno, 
	e.data_emprestimo,
	e.data_devolucao
from emprestimo e
left join aluno a on a.idaluno = e.idaluno;

-- 37#
select distinct(l.nome) as livro
from emprestimo_livro el
left join livro l on l.idlivro = el.idlivro;