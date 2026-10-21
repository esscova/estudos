-- 26#
select count(*) from livro;

-- 27#
select sum(valor)from emprestimo;

-- 28#
select round(avg(valor), 2) from emprestimo;

-- 29#
select max(valor) from emprestimo;

-- 30#
select min(valor) from emprestimo;

-- 31#
select sum(valor)
from emprestimo
where data_emprestimo 
	between '2012-05-05' and '2012-05-10';

-- 32#
select count(*)
from emprestimo
where data_emprestimo
	between '2012-05-01' and '2012-05-05';