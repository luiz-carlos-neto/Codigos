/* ### PARTE 1 — Evolução da estrutura (15 pontos): `01_estrutura.sql`

**1.1** Criem a tabela `Categorias` com `Codigo` como chave primária auto incremento e `Nome` obrigatório e único.

**1.2** Usem `ALTER TABLE` para adicionar à tabela `Produtos`:

- `CategoriaId`, inteiro, com chave estrangeira para `Categorias`;
- `Estoque`, inteiro, obrigatório e com valor padrão `0`.

**1.3** Insiram as categorias e associem os produtos pelos códigos indicados. Façam as associações com `UPDATE` e `WHERE`.

| Categoria | Produtos (`Codigo`) |
|---|---|
| Higiene e Limpeza | 1, 6, 7, 8 |
| Alimentação | 2, 3 |
| Acessórios | 4, 5 |
| Brinquedos | 9, 10 |
| Saúde e Bem-estar | 11 |

Definam o estoque inicial como **20 unidades** para cada produto, exceto o produto **2 (Ração Premium), com 3 unidades**, e o produto **6 (Shampoo Filhotes, inativo), com 0**. As vendas que já existem no script-base são históricas e não devem ser descontadas novamente desse estoque inicial.

**1.4** Adicionem `CEP VARCHAR(9)` em `Clientes` e preencham o CEP de dois clientes à escolha do grupo. */

create table Categorias(
	Codigo int(10) primary key auto_increment,
    nome varchar(70) not null);
    
alter table Produtos add CategoriaID int(10), add Estoque int(10) not null default 0;

alter table produtos add constraint fkProdutos foreign key (CategoriaID) references Categorias (Codigo);

insert into Categorias (nome) values 
	('Higiene e Limpeza'),
    ('Alimentação'),
    ('Acessórios'),
    ('Brinquedos'),
    ('Saúde e Bem-Estar');

update Produtos set CategoriaID = 1 where Codigo = 1 or Codigo = 6 or Codigo = 7 or Codigo = 8;

update Produtos set CategoriaID = 2 where Codigo = 2 or Codigo = 3;

update Produtos set CategoriaID = 3 where Codigo = 4 or Codigo = 5;

update Produtos set CategoriaID = 4 where Codigo = 9 or Codigo = 10;

update Produtos set CategoriaID = 5 where Codigo = 11;

alter table Clientes add CEP varchar(9);

update Clientes set CEP = '12236-720' where codigo = 4;

update Clientes set CEP = '12208-359' where codigo = 12;