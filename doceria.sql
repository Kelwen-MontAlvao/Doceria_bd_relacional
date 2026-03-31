create database doceria;
use doceria;

create table clientes(
codigo int not null auto_increment,
nome varchar(40) not null,
data_nascimento date not null,
sexo enum('M', 'F') not null,
cep char(9),
rua varchar(25) not null,
numero int not null,
bairro varchar(25),
cidade varchar(25) default'Campinas',
estado enum('SP', 'RJ', 'MG'),
PRIMARY KEY(codigo)
);
create table produtos(
codigo int not null auto_increment,
nome varchar(50) not null,
preco decimal(5,2)not null,
PRIMARY KEY(codigo)
);

create table vendas(
codigo int not null auto_increment,
data_pedido date not null,
sub_total decimal(6,2)not null,
desconto decimal(5,2)not null,
total decimal(6,2)not null,
PRIMARY KEY(codigo),
codigo_cliente int,
foreign key (codigo_cliente)
References clientes(codigo)
);

create table itens_vendidos(
codigo int not null auto_increment,
PRIMARY KEY(codigo),
codigo_venda int,
foreign key (codigo_venda)
References vendas(codigo),
codigo_produto int,
foreign key (codigo_produto)
References produtos(codigo),
quantidade int not null,
total_por_produto decimal(6,2) not null
);

INSERT INTO produtos (nome, preco) VALUES 
('Bolo de Chocolate', 45.00),
('Bolo de Nutella', 55.00),
('Brigadeiro Gourmet', 5.00),
('Pudim', 12.00),
('Coxinha de Nutella', 8.50);

INSERT INTO vendas (data_venda, valor_total, codigo_cliente) VALUES 
('2026-03-30', 60.00, 1),
('2026-03-30', 45.00, 2),
('2026-03-31', 110.00, 3),
('2026-04-01', 35.00, 4),
('2026-04-01', 55.00, 5);

INSERT INTO itens_vendidos (codigo_venda, codigo_produto, quantidade, preco_unitario) VALUES 
(1, 4, 5, 12.00),
(2, 1, 1, 45.00),
(3, 2, 2, 55.00),
(4, 3, 7, 5.00),
(5, 2, 1, 55.00);

UPDATE clientes SET estado = 'RJ';
SELECT * FROM clientes WHERE bairro = 'Centro' ORDER BY nome;
SELECT * FROM clientes WHERE estado = 'RJ' ORDER BY nome;
SELECT * FROM clientes WHERE nome LIKE 'João%' ORDER BY nome;
SELECT * FROM produtos WHERE preco > 10 ORDER BY preco;
SELECT * FROM produtos WHERE nome LIKE '%bolo%' ORDER BY nome;
SELECT * FROM vendas WHERE data_venda = '2026-03-30' ORDER BY data_venda;
SELECT * FROM vendas WHERE valor_total > 50 ORDER BY valor_total DESC;
SELECT * FROM itens_vendidos WHERE quantidade >= 2 ORDER BY quantidade;
SELECT * FROM clientes WHERE estado = 'RJ' AND nome LIKE '%s%' ORDER BY nome;
SELECT * FROM produtos WHERE preco < 20 ORDER BY nome;
SELECT * FROM clientes WHERE nome LIKE '%o' ORDER BY nome;
SELECT * FROM vendas WHERE valor_total BETWEEN 30 AND 100 ORDER BY valor_total;
SELECT * FROM produtos WHERE nome LIKE '%nutella%' ORDER BY nome;


