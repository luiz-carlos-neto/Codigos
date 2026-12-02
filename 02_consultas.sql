/* ### PARTE 2 — Consultas (20 pontos): `02_consultas.sql`

Cada consulta deve ter comentário com o número do item e o que ela responde.

**2.1 (filtros combinados)** Listem código, nome, cidade e data de nascimento dos clientes do estado **SP**, nascidos entre **01/01/1985 e 31/12/1992**, cujo nome começa com **A** ou **C**. Ordenem por nome. Cuidem da 
precedência entre `AND` e `OR`.

**2.2 (valores nulos)** Listem todos os clientes, mostrando `SEM E-MAIL` quando o e-mail for nulo e `SEM CEP` quando o CEP for nulo.

**2.3 (INNER JOIN)** Exibam um relatório detalhado das vendas com nome do cliente, descrição do produto, data, quantidade, valor unitário praticado e total do item (`Quantidade × ValorVenda`), da venda mais recente para a mais 
antiga.

**2.4 (LEFT JOIN)** Listem código e nome dos clientes que nunca compraram.

**2.5 (RIGHT JOIN)** Listem os produtos que nunca foram vendidos. A solução deve usar obrigatoriamente `RIGHT JOIN`.

**2.6 (CASE)** Classifiquem todos os clientes, inclusive quem nunca comprou, conforme o total gasto (soma de `Quantidade × ValorVenda`):

| Total gasto | Perfil |
|---|---|
| R$ 0, sem compras | Sem Compras |
| Até R$ 249,99 | Bronze |
| De R$ 250,00 a R$ 599,99 | Prata |
| R$ 600,00 ou mais | Ouro |
*/

select Codigo, Nome, Cidade, DataNascimento
from clientes
where uf = 'SP' and DataNascimento>=19850101 and DataNascimento<=19921231 and nome like 'A%' or nome like 'C%'
order by nome;

select Nome, Cidade, DataNascimento, UF, IFNULL (Email,'Sem Email') as Email, IFNULL (CEP,'Sem CEP') as CEP 
from Clientes;

select C.Nome, P.Descricao, V.DataVenda, V.Quantidade, P.ValorVenda, (V.Quantidade * P.ValorVenda) as 'Total do Item'
from Clientes as C
inner join Vendas V on (C.Codigo = V.Cliente)
inner join Produtos P on (V.Produto = P.Codigo)
group by C.Nome
order by V.DataVenda;

select C.Codigo, C.Nome 
from Clientes C
left join Vendas V on (C.Codigo = V.Cliente)
group by C.Nome;