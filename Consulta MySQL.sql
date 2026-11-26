pesquisa de 50 nomes da lista clientes
select nome from clientes
limit 50;

/*pesquisa de ticekt medio*/
select cliente_id, avg(preco_total)
as ticket_medio from alugueis
group by cliente_id;

/*quais dias tem maiores quantidades reservas*/
select cliente_id, avg (datediff (data_fim,data_inicio))
as media_dias_estadias
from alugueis
group by cliente_id
order by media_dias_estadias desc;



#17/11

/*
1° consulta

Apṕos as consutas anteriores, a plataforma solicitou alguas mudanças.
Foi observado que não temos a quantidade de propriedades por proprietarios.
Tambem foi pedido que açterassemos a tabela alugueis para "reservas", o que faz mais sentido ṕara o banco.
*/

ALTER TABLE proprietarios
ADD qnt_hospedagem INT;

Alter Table proprietarios
DROP qnt_hospedagem;

ALTER TABLE proprietarios
ADD qnt_hospedagens INT;

#Renomeando o nome das tabelas
ALTER TABLE alugueis 
RENAME to reservas;

#renomeando coluna na tabela reservas
ALTER TABLE reservas
rename column aluguel_id
to reserva_id;

#Seleção das ospedagens inativas a partir do id
SELECT * FROM hospedagens
WHERE hospedagem_id IN ("1","10","100");

#Alterando as hospedagens para ativas baseando - se no ID

UPDATE hospedagens 
SET ativo = 1
WHERE hospedagem_id IN ("1","10","100");

#alterar o email do proprietario de id 1009 para daniela_120@email.com

SELECT *from proprietarios
where proprietario_id = "1009";

update proprietarios
set contato = 'daniela_120@email.com';
1, 10, 100



