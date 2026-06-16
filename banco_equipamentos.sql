CREATE DATABASE IF NOT EXISTS controle_emprestimos
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE controle_emprestimos;

DROP TABLE IF EXISTS equipamentos;
DROP TABLE IF EXISTS usuarios;

CREATE TABLE IF NOT EXISTS usuarios (
  id_usuario INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  login_mysql VARCHAR(80) NOT NULL UNIQUE,
  perfil ENUM('Administrador', 'Professor', 'Assistente') NOT NULL,
  ativo BOOLEAN NOT NULL DEFAULT TRUE,
  data_cadastro DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE IF NOT EXISTS equipamentos (
  id_equipamento INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  categoria VARCHAR(60) NOT NULL,
  patrimonio VARCHAR(40) NOT NULL UNIQUE,
  quantidade INT NOT NULL DEFAULT 1,
  localizacao VARCHAR(100) NOT NULL,
  status ENUM('Disponivel', 'Emprestado', 'Manutencao', 'Indisponivel') NOT NULL DEFAULT 'Disponivel',
  data_cadastro DATE NOT NULL DEFAULT (CURRENT_DATE),
  CHECK (quantidade >= 0)
);

INSERT IGNORE INTO usuarios
  (nome, login_mysql, perfil, ativo, data_cadastro)
VALUES
  ('Administrador da Escola', 'admin_escola', 'Administrador', TRUE, '2026-06-01'),
  ('Professor da Escola', 'professor_escola', 'Professor', TRUE, '2026-06-01'),
  ('Assistente da Escola', 'assistente_escola', 'Assistente', TRUE, '2026-06-01');

INSERT IGNORE INTO equipamentos
  (nome, categoria, patrimonio, quantidade, localizacao, status, data_cadastro)
VALUES
  ('Notebook Dell Inspiron', 'Notebook', 'PAT-001', 5, 'Laboratorio de Informatica', 'Disponivel', '2026-06-01'),
  ('Projetor Epson X39', 'Projetor', 'PAT-002', 2, 'Sala dos Professores', 'Disponivel', '2026-06-01'),
  ('Caixa de Som JBL', 'Audio', 'PAT-003', 3, 'Auditorio', 'Emprestado', '2026-06-01'),
  ('Tablet Samsung A9', 'Tablet', 'PAT-004', 10, 'Biblioteca', 'Disponivel', '2026-06-01'),
  ('Microfone Sem Fio', 'Audio', 'PAT-005', 4, 'Auditorio', 'Manutencao', '2026-06-01');

CREATE USER IF NOT EXISTS 'admin_escola'@'localhost' IDENTIFIED BY 'Admin@123';
ALTER USER 'admin_escola'@'localhost' IDENTIFIED BY 'Admin@123';
CREATE USER IF NOT EXISTS 'professor_escola'@'localhost' IDENTIFIED BY 'Professor@123';
ALTER USER 'professor_escola'@'localhost' IDENTIFIED BY 'Professor@123';
CREATE USER IF NOT EXISTS 'assistente_escola'@'localhost' IDENTIFIED BY 'Assistente@123';
ALTER USER 'assistente_escola'@'localhost' IDENTIFIED BY 'Assistente@123';

GRANT ALL PRIVILEGES ON controle_emprestimos.* TO 'admin_escola'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON controle_emprestimos.equipamentos
TO 'professor_escola'@'localhost';

GRANT SELECT
ON controle_emprestimos.usuarios
TO 'professor_escola'@'localhost';

GRANT SELECT
ON controle_emprestimos.equipamentos
TO 'assistente_escola'@'localhost';

GRANT SELECT
ON controle_emprestimos.usuarios
TO 'assistente_escola'@'localhost';

FLUSH PRIVILEGES;
