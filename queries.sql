CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    quantidade_estoque INT NOT NULL
);

CREATE TABLE vendas (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    data_venda DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_produto INT,
    quantidade_vendida INT NOT NULL,
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

INSERT INTO produtos (nome, preco, quantidade_estoque) VALUES
('Notebook Gamer', 4500.00, 10),
('Mouse Sem Fio', 150.00, 50),
('Teclado Mecânico', 350.00, 25);


CREATE TRIGGER tg_atualiza_estoque_apos_venda
AFTER INSERT ON vendas
FOR EACH ROW
UPDATE produtos SET quantidade_estoque = quantidade_estoque - NEW.quantidade_vendida WHERE id_produto = NEW.id_produto;

INSERT INTO vendas (id_produto, quantidade_vendida) VALUES (1, 2);

SELECT * FROM produtos;