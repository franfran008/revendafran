select * from funcionarios f where nome like '%Torres';

explain select * from funcionarios f where nome like '%Torres';

create index idx_funcionarios_nome on funcionarios(nome);

alter table funcionarios alter column cargo set data type int using cargo::integer;

alter table funcionarios alter column salario set data type varchar using salario::varchar;

create user francisco with password '123456';

grant all privileges on all tables in schema public to francisco;

create user joao_pedro with password '123456';

grant select on clientes to joao_pedro;

select * from clientes c; 

select * from funcionarios f where nome like '%Torres';

explain select * from funcionarios f where nome like '%Torres';

create index idx_funcionarios_nome on funcionarios(nome);

alter table funcionarios alter column cargo set data type int using cargo::integer;

alter table funcionarios alter column salario set data type varchar using salario::varchar;


select c.nome, v.status 
from clientes c
inner join vendas v on c.cliente_id = v.cliente_id;


SELECT c.nome, v.status
FROM clientes c
LEFT JOIN vendas v ON c.cliente_id = v.cliente_id;



SELECT c.nome, v.status
FROM clientes c
right JOIN vendas v ON c.cliente_id = v.cliente_id;


select c.nome, p.nome
from clientes c 
inner join vendas v on c.cliente_id = v.cliente_id 
inner join itens_venda iv on v.venda_id = iv.venda_id 
inner join produtos p on p.produto_id = iv.produto_id; 


select c.nome, p.nome
from clientes c 
left join vendas v on c.cliente_id = v.cliente_id 
left join itens_venda iv on v.venda_id = iv.venda_id 
left join produtos p on p.produto_id = iv.produto_id;


select c.nome, p.nome
from clientes c 
right join vendas v on c.cliente_id = v.cliente_id 
right join itens_venda iv on v.venda_id = iv.venda_id 
right join produtos p on p.produto_id = iv.produto_id;

select c.nome as cliente, f.nome as funcionario
from clientes c 
inner join vendas v on c.cliente_id = v.cliente_id 
inner join funcionarios f on v.funcionario_id = f.funcionario_id;

select c.nome as cliente, f.nome as funcionario
from clientes c 
left join vendas v on c.cliente_id = v.cliente_id 
left join funcionarios f on v.funcionario_id = f.funcionario_id;

select c.nome as cliente, f.nome as funcionario
from clientes c 
right join vendas v on c.cliente_id = v.cliente_id 
right join funcionarios f on v.funcionario_id = f.funcionario_id;
