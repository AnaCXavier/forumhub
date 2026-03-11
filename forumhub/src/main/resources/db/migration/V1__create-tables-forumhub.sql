CREATE TABLE usuarios (
    id BIGSERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL
);

CREATE TABLE cursos (
    id BIGSERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(100) NOT NULL
);

CREATE TABLE topicos (
    id BIGSERIAL PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    mensagem TEXT NOT NULL,
    data_criacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    autor_id BIGINT NOT NULL,
    curso_id BIGINT NOT NULL,
    CONSTRAINT fk_topicos_autor FOREIGN KEY (autor_id) REFERENCES usuarios(id),
    CONSTRAINT fk_topicos_curso FOREIGN KEY (curso_id) REFERENCES cursos(id)
);

CREATE TABLE respostas (
    id BIGSERIAL PRIMARY KEY,
    mensagem TEXT NOT NULL,
    topico_id BIGINT NOT NULL,
    data_criacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    autor_id BIGINT NOT NULL,
    solucao BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_respostas_topico FOREIGN KEY (topico_id) REFERENCES topicos(id),
    CONSTRAINT fk_respostas_autor FOREIGN KEY (autor_id) REFERENCES usuarios(id)
);

-- Inserir alguns cursos iniciais
INSERT INTO cursos (nome, categoria) VALUES ('Java e Spring Boot', 'Programação');
INSERT INTO cursos (nome, categoria) VALUES ('PostgreSQL para Iniciantes', 'Banco de Dados');
INSERT INTO cursos (nome, categoria) VALUES ('Segurança com JWT', 'Segurança');

-- Inserir um usuário padrão (senha: 123456 - BCrypt)
-- $2a$10$Y50UaEVPxhkUJ8tdFvTYUXjzhSIjozMvbb6VaxIdnFP8ap.00QKuW
INSERT INTO usuarios (nome, email, senha) VALUES ('Admin', 'admin@forumhub.com', '$2a$10$Y50UaEVPxhkUJ8tdFvTYUXjzhSIjozMvbb6VaxIdnFP8ap.00QKuW');
