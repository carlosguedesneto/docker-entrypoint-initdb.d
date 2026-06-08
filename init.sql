CREATE TABLE IF NOT EXISTS monitoramentos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    regiao VARCHAR(100) NOT NULL,
    satelite VARCHAR(100) NOT NULL,
    status_vegetacao VARCHAR(50) NOT NULL,
    data_hora TIMESTAMP NOT NULL
);

CREATE TABLE IF NOT EXISTS alertas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tipo_alerta VARCHAR(100) NOT NULL,
    nivel_risco VARCHAR(50) NOT NULL,
    descricao VARCHAR(255),
    data_hora TIMESTAMP NOT NULL,
    monitoramento_id BIGINT NOT NULL,
    CONSTRAINT fk_alerta_monitoramento
        FOREIGN KEY (monitoramento_id)
        REFERENCES monitoramentos(id)
);

INSERT INTO monitoramentos (regiao, satelite, status_vegetacao, data_hora)
VALUES ('Amazônia Norte', 'MiniSat-01', 'Verde saudável', CURRENT_TIMESTAMP);

INSERT INTO monitoramentos (regiao, satelite, status_vegetacao, data_hora)
VALUES ('Amazônia Sul', 'MiniSat-02', 'Área escurecida', CURRENT_TIMESTAMP);

INSERT INTO alertas (tipo_alerta, nivel_risco, descricao, data_hora, monitoramento_id)
VALUES ('Queimada', 'Alto', 'Possível foco de queimada identificado por IA', CURRENT_TIMESTAMP, 2);

INSERT INTO alertas (tipo_alerta, nivel_risco, descricao, data_hora, monitoramento_id)
VALUES ('Desmatamento', 'Médio', 'Mudança de cor na vegetação detectada', CURRENT_TIMESTAMP, 2);