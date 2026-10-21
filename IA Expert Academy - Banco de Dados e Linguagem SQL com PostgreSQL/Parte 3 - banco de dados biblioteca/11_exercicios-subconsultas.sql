-- 49#
select 
	data_emprestimo,
	valor
from emprestimo
where valor > (select avg(valor) from emprestimo);

-- 50#
select
	data_emprestimo,
	valor
from emprestimo
where idemprestimo in (
	select idemprestimo
	from emprestimo_livro
	group by idemprestimo
	having count(*) > 1
);

-- 51#
select 
	data_emprestimo,
	valor
from emprestimo
where valor < (select sum(valor) from emprestimo);