-- ============================================================
-- DDL - Sistema de Academia (MySQL 8+)
-- ============================================================

CREATE DATABASE IF NOT EXISTS academia
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE academia;

CREATE TABLE instrutor (
  id_instrutor   INT AUTO_INCREMENT PRIMARY KEY,
  nome           VARCHAR(100) NOT NULL,
  cpf            VARCHAR(14)  NOT NULL UNIQUE,
  cref           VARCHAR(20)  NOT NULL UNIQUE,
  email          VARCHAR(100) UNIQUE,
  telefone       VARCHAR(20),
  especialidade  VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE aluno (
  id_aluno         INT AUTO_INCREMENT PRIMARY KEY,
  nome             VARCHAR(100) NOT NULL,
  cpf              VARCHAR(14)  NOT NULL UNIQUE,
  data_nascimento  DATE,
  email            VARCHAR(100) UNIQUE,
  telefone         VARCHAR(20),
  endereco         VARCHAR(200),
  data_cadastro    DATE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE modalidade (
  id_modalidade    INT AUTO_INCREMENT PRIMARY KEY,
  nome_modalidade  VARCHAR(50) NOT NULL,
  descricao        TEXT
) ENGINE=InnoDB;

CREATE TABLE exercicio (
  id_exercicio    INT AUTO_INCREMENT PRIMARY KEY,
  nome_exercicio  VARCHAR(100) NOT NULL,
  grupo_muscular  VARCHAR(50),
  descricao       TEXT
) ENGINE=InnoDB;

CREATE TABLE plano (
  id_plano       INT AUTO_INCREMENT PRIMARY KEY,
  nome_plano     VARCHAR(50) NOT NULL,
  descricao      TEXT,
  valor_mensal   DECIMAL(10,2) NOT NULL,
  duracao_meses  INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE matricula (
  id_matricula  INT AUTO_INCREMENT PRIMARY KEY,
  id_aluno      INT NOT NULL,
  id_plano      INT NOT NULL,
  data_inicio   DATE NOT NULL,
  data_fim      DATE,
  status        VARCHAR(20) NOT NULL DEFAULT 'ativa',
  CONSTRAINT fk_matricula_aluno
    FOREIGN KEY (id_aluno) REFERENCES aluno (id_aluno)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_matricula_plano
    FOREIGN KEY (id_plano) REFERENCES plano (id_plano)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE ficha_treino (
  id_ficha       INT AUTO_INCREMENT PRIMARY KEY,
  id_aluno       INT NOT NULL,
  id_instrutor   INT NOT NULL,
  data_criacao   DATE NOT NULL,
  data_validade  DATE,
  objetivo       VARCHAR(100),
  CONSTRAINT fk_ficha_aluno
    FOREIGN KEY (id_aluno) REFERENCES aluno (id_aluno)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_ficha_instrutor
    FOREIGN KEY (id_instrutor) REFERENCES instrutor (id_instrutor)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE pagamento (
  id_pagamento     INT AUTO_INCREMENT PRIMARY KEY,
  id_matricula     INT NOT NULL,
  data_pagamento   DATE NOT NULL,
  valor_pago       DECIMAL(10,2) NOT NULL,
  forma_pagamento  VARCHAR(20),
  status_pagamento VARCHAR(20) NOT NULL DEFAULT 'pendente',
  CONSTRAINT fk_pagamento_matricula
    FOREIGN KEY (id_matricula) REFERENCES matricula (id_matricula)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE ficha_exercicio (
  id_ficha       INT NOT NULL,
  id_exercicio   INT NOT NULL,
  series         INT,
  repeticoes     INT,
  carga          DECIMAL(6,2),
  tempo_descanso INT,
  ordem          INT,
  PRIMARY KEY (id_ficha, id_exercicio),
  CONSTRAINT fk_fichaex_ficha
    FOREIGN KEY (id_ficha) REFERENCES ficha_treino (id_ficha)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_fichaex_exercicio
    FOREIGN KEY (id_exercicio) REFERENCES exercicio (id_exercicio)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE matricula_modalidade (
  id_matricula   INT NOT NULL,
  id_modalidade  INT NOT NULL,
  PRIMARY KEY (id_matricula, id_modalidade),
  CONSTRAINT fk_matmod_matricula
    FOREIGN KEY (id_matricula) REFERENCES matricula (id_matricula)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_matmod_modalidade
    FOREIGN KEY (id_modalidade) REFERENCES modalidade (id_modalidade)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE instrutor_modalidade (
  id_instrutor   INT NOT NULL,
  id_modalidade  INT NOT NULL,
  PRIMARY KEY (id_instrutor, id_modalidade),
  CONSTRAINT fk_insmod_instrutor
    FOREIGN KEY (id_instrutor) REFERENCES instrutor (id_instrutor)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_insmod_modalidade
    FOREIGN KEY (id_modalidade) REFERENCES modalidade (id_modalidade)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
