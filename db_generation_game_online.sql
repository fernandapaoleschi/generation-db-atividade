USE db_generation_game_online;

-- Criando a tabela de classes
CREATE TABLE tb_classes (
    id_classe INT AUTO_INCREMENT PRIMARY KEY,
    nome_classe VARCHAR(50) NOT NULL,
    descricao VARCHAR(100) NOT NULL
);

CREATE TABLE tb_personagens (
	id_personagem INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    nivel INT NOT NULL,
    id_classe INT,
    FOREIGN KEY (id_classe) REFERENCES tb_classes(id_classe)
);

INSERT INTO tb_classes (nome_classe, descricao) VALUES
("Guerreiro", "Combate corpo a corpo"),
("Arqueiro", "Ataques à distância"),
("Mago", "Usuário de magia"),
("Assassino", "Ataques rápidos e furtivos"),
("Paladino", "Defesa e suporte");

INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, nivel, id_classe) VALUES
("Carlos", 2500, 1500, 30, 1),
("Cecilia", 1800, 1200, 25, 2),
("Bruno", 3000, 900, 35, 4),
("Camila", 2200, 2000, 40, 5),
("Diego", 1900, 1100, 28, 3),
("Clara", 2700, 1800, 33, 1),
("Rafael", 1600, 1400, 22, 2),
("Caio", 2100, 1000, 27, 4);

SELECT * FROM tb_personagens
WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens
WHERE nome LIKE "%C%";

SELECT 
    p.nome,
    p.poder_ataque,
    p.poder_defesa,
    p.nivel,
    c.nome_classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.id_classe = c.id_classe;

SELECT 
    p.nome,
    p.poder_ataque,
    p.poder_defesa,
    p.nivel,
    c.nome_classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.id_classe = c.id_classe
WHERE c.nome_classe = "Arqueiro";