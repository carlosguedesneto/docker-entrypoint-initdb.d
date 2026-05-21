CREATE TABLE IF NOT EXISTS pets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo_animal VARCHAR(255),
    especie VARCHAR(255),
    nome VARCHAR(255) NOT NULL,
    idade INT,
    raca VARCHAR(255) NOT NULL
);

INSERT INTO pets (codigo_animal, especie, nome, raca, idade)
VALUES ('PET001', 'Cachorro', 'Berinjela', 'Labrador', 4);

INSERT INTO pets (codigo_animal, especie, nome, raca, idade)
VALUES ('PET002', 'Cachorro', 'Luna', 'Poodle', 2);