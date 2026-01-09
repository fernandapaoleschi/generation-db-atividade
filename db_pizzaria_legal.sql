USE db_pizzaria_legal;
CREATE TABLE tb_pizzas (
    id_pizza INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    tamanho VARCHAR(20) NOT NULL,
    valor DECIMAL(6,2) NOT NULL,
    ingredientes VARCHAR(150) NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

INSERT INTO tb_categorias (nome_categoria, descricao) VALUES
("Tradicional", "Pizzas salgadas tradicionais"),
("Especial", "Pizzas com ingredientes especiais"),
("Doce", "Pizzas doces"),
("Vegetariana", "Pizzas sem carne"),
("Premium", "Pizzas gourmet");

INSERT INTO tb_pizzas (nome, tamanho, valor, ingredientes, id_categoria) VALUES
("Margherita", "Grande", 48.00, "Molho, mussarela, manjericão", 1),
("Calabresa", "Grande", 45.00, "Calabresa, cebola, mussarela", 1),
("Quatro Queijos", "Grande", 55.00, "Mussarela, gorgonzola, parmesão, catupiry", 2),
("Frango com Catupiry", "Grande", 60.00, "Frango, catupiry, milho", 2),
("Chocolate", "Média", 50.00, "Chocolate ao leite", 3),
("Romeu e Julieta", "Média", 52.00, "Goiabada e queijo", 3),
("Vegetariana", "Grande", 58.00, "Legumes, tomate, mussarela", 4),
("Massa Premium", "Grande", 95.00, "Ingredientes especiais", 5);

SELECT * FROM tb_pizzas
WHERE valor > 45.00;


SELECT * FROM tb_pizzas
WHERE valor BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas
WHERE nome LIKE "%M%";


SELECT 
    p.nome,
    p.tamanho,
    p.valor,
    p.ingredientes,
    c.nome_categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.id_categoria = c.id_categoria;

SELECT 
    p.nome,
    p.tamanho,
    p.valor,
    p.ingredientes,
    c.nome_categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.id_categoria = c.id_categoria
WHERE c.nome_categoria = "Doce";