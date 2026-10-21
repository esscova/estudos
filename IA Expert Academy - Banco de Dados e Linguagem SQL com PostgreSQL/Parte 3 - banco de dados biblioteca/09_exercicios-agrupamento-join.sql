-- 38#
select 
	e.nome as editora,
	count(*) as total_livros
from livro l
left join editora e on e.ideditora = l.ideditora
group by editora;

-- 39#
select
	c.nome as categoria,
	count(*) as total_livros
from livro l
left join categoria c on c.idcategoria = l.idcategoria
group by categoria;

--40#
select
	a.nome, 
	count(la.idlivro)
from livro_autor la
left join autor a on a.idautor = la.idautor
group by a.nome;

-- 41#
select
	a.nome as aluno,
	count(*) as total
from emprestimo e
left join aluno a on a.idaluno = e.idaluno
group by a.nome;

-- 42#
select
	a.nome as aluno,
	sum(e.valor) as valor_total
from emprestimo e
left join aluno a on a.idaluno = e.idaluno
group by aluno;

-- 43#
select
	a.nome as aluno,
	sum(e.valor) as valor_total
from emprestimo e
left join aluno a on a.idaluno = e.idaluno
group by aluno
having sum(e.valor) > 12;