CREATE DATABASE catalogo_simples;
USE catalogo_simples;
CREATE TABLE produtos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  categoria VARCHAR(50) NOT NULL,
  preco DECIMAL(10,2) NOT NULL,
  estoque INT NOT NULL
);

-- Inserir dados
INSERT INTO produtos (nome, categoria, preco, estoque) VALUES
('Smartphone X', 'Eletrônicos', 1599.90, 10),
('Cadeira Office', 'Móveis', 249.50, 15),
('Caderno Universitário', 'Livros', 23.90, 50),
('Arroz Tipo 1 - 5kg', 'Alimentos', 18.75, 30),
('Caneta Gel Azul', 'Papelaria', 3.40, 200);

-- Atualizar preço
UPDATE produtos
SET preco = 1699.90
WHERE nome = 'Smartphone X';

-- Remover produto
DELETE FROM produtos
WHERE nome = 'Arroz Tipo 1 - 5kg';


-- Consultas
SELECT nome, preco FROM produtos;
SELECT * FROM produtos WHERE categoria = 'Livros';
SELECT * FROM produtos WHERE preco > 100 AND estoque > 5;
SELECT * FROM produtos WHERE nome LIKE 'C%';

-- Agregações
SELECT AVG(preco) AS preco_medio FROM produtos;
SELECT MAX(preco) AS mais_caro, MIN(preco) AS mais_barato FROM produtos;
SELECT * FROM produtos ORDER BY estoque DESC LIMIT 3;

