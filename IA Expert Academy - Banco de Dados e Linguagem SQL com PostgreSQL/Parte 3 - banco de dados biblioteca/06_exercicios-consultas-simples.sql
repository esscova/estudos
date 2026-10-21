
-- 19#
select nome 
from autor
order by nome asc;

-- 20#
select nome
from aluno
where nome ilike 'p%';

-- 21#
-- BD::1 Java::3
select nome
from livro
where idcategoria in (1,3);

-- 22# bookman::1
select nome
from livro
where ideditora = 1;

-- 23#
select * 
from emprestimo
where data_emprestimo 
	between '2012-05-05' and '2012-05-10';

-- 24#
select * 
from emprestimo
where data_emprestimo 
	not between '2012-05-05' and '2012-05-10';

-- 25#
select *
from emprestimo
where devolvido = 'S';