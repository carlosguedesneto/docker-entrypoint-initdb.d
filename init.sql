CREATE TABLE IF NOT EXISTS cachorros (
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(255) NOT NULL,
idade INT(2),
raca VARCHAR(255) NOT NULL
);

INSERT INTO cachorros (nome, idade, raca) VALUES ('Berinjela', 4, 'Labrador');
INSERT INTO cachorros (nome, idade, raca) VALUES ('Luna', 2, 'Poodle');
INSERT INTO cachorros (nome, idade, raca) VALUES ('Bob', 7, 'Vira-lata');
INSERT INTO cachorros (nome, idade, raca) VALUES ('Maya', 5, 'Bulldog');
INSERT INTO cachorros (nome, idade, raca) VALUES ('Thor', 3, 'Husky');