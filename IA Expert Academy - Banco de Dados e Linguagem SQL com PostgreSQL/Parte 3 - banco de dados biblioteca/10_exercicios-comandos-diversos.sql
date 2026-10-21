-- 44#
select 
	upper(nome) as aluno
from aluno 
order by nome desc;

-- 45#
select *
from emprestimo
where extract(year from data_emprestimo) = 2012
  and extract(month from data_emprestimo) = 4;

-- 46#
select *,
	case
		when devolvido = 'S' then 'Devolução completa'
		else 'Em atraso'
	end as status
from emprestimo;

-- 47#
select substr(nome, 5, 10) as nome_slice
from autor;

-- 48#
select 
	valor,
	case extract(month from data_emprestimo)
		when 1 then 'Janeiro'
		when 2 then 'Fevereiro'
		when 3 then 'Março'
        when 4 then'Abril'
        when 5 then'Maio'
        when 6 then'Junho'
        when 7 then'Julho'
        when 8 then'Agosto'
        when 9 then'Setembro'
        when 10 then 'Outubro'
        when 11 then 'Novembro'
        when 12 then 'Dezembro'
	end as mes
from emprestimo;
