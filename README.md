

🍰 Banco de Dados - Sistema de Doceria

##  Descrição

Projeto de modelagem e implementação de um banco de dados relacional para uma doceria, com foco no controle de clientes, produtos e vendas.

O sistema permite armazenar e consultar informações essenciais para a operação, simulando um cenário real de negócio.

---

## Tecnologias

* MySQL
* SQL (DDL e DML)

---

## Modelagem do Banco

O banco de dados `doceria` foi estruturado com as seguintes entidades:

### Clientes

Responsável por armazenar os dados dos clientes.

Principais atributos:

* Código (PK)
* Nome
* Data de nascimento
* Sexo
* Endereço completo
* Estado (SP, RJ, MG)

---

### Produtos

Armazena os produtos disponíveis para venda.

Principais atributos:

* Código (PK)
* Nome
* Preço

---

### Vendas

Registra as transações realizadas.

Principais atributos:

* Código (PK)
* Data do pedido
* Subtotal
* Desconto
* Total
* Código do cliente (FK)

---

### Itens Vendidos

Tabela associativa entre vendas e produtos.

Principais atributos:

* Código (PK)
* Código da venda (FK)
* Código do produto (FK)
* Quantidade
* Total por produto

---

##  Relacionamentos

* Um cliente pode realizar várias vendas (1:N)
* Uma venda pode conter vários produtos (1:N)
* Produtos e vendas possuem relação N:N, resolvida pela tabela `itens_vendidos`

---

##  Funcionalidades Implementadas

* Criação de banco e tabelas (CREATE DATABASE / CREATE TABLE)
* Inserção de dados (INSERT)
* Atualização de registros (UPDATE)
* Consultas com:

  * WHERE
  * LIKE
  * ORDER BY
  * BETWEEN

---

##  Exemplos de Consultas

```sql
-- Produtos com preço maior que 10
SELECT * FROM produtos 
WHERE preco > 10 
ORDER BY preco;

-- Clientes do estado RJ
SELECT * FROM clientes 
WHERE estado = 'RJ' 
ORDER BY nome;

-- Vendas entre valores específicos
SELECT * FROM vendas 
WHERE valor_total BETWEEN 30 AND 100 
ORDER BY valor_total;
```

---

##  Pontos de Atenção

Durante o desenvolvimento, foram identificadas inconsistências que devem ser ajustadas:

* Diferença entre nomes de colunas nas tabelas e nos INSERTs
* Necessidade de padronização dos campos (`data_pedido` vs `data_venda`, `total` vs `valor_total`)

---

##  Aprendizados

Com este projeto foi possível desenvolver habilidades em:

* Modelagem de banco de dados relacional
* Uso de chaves primárias e estrangeiras
* Escrita de queries SQL
* Organização de dados e relacionamentos

---

## Possíveis Melhorias

* Inserção de dados completos na tabela clientes
* Criação de índices para otimização
* Implementação de views e procedures
* Integração com backend (Java ou API REST)


