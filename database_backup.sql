-- Backup do Banco de Dados - Sistema de Cadastro de Imóveis
-- Prefeitura Municipal de São Leopoldo
-- Data: 2026-03-27

-- Criar banco de dados
CREATE DATABASE IF NOT EXISTS cadastro_imoveis;
USE cadastro_imoveis;

-- Tabela de usuários
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  openId VARCHAR(64) UNIQUE NOT NULL,
  name TEXT,
  email VARCHAR(320),
  loginMethod VARCHAR(64),
  role ENUM('user', 'admin') DEFAULT 'user',
  createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  lastSignedIn TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de pessoas
CREATE TABLE IF NOT EXISTS pessoas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(255) NOT NULL,
  dataNascimento DATE NOT NULL,
  cpf VARCHAR(14) UNIQUE NOT NULL,
  sexo VARCHAR(1),
  telefone VARCHAR(20),
  email VARCHAR(255),
  createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_cpf (cpf),
  INDEX idx_nome (nome)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de imóveis
CREATE TABLE IF NOT EXISTS imoveis (
  id INT AUTO_INCREMENT PRIMARY KEY,
  inscricaoMunicipal INT AUTO_INCREMENT UNIQUE NOT NULL,
  logradouro VARCHAR(255) NOT NULL,
  numero VARCHAR(20) NOT NULL,
  bairro VARCHAR(255) NOT NULL,
  complemento VARCHAR(255),
  proprietarioId INT NOT NULL,
  createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (proprietarioId) REFERENCES pessoas(id) ON DELETE RESTRICT,
  INDEX idx_inscricao (inscricaoMunicipal),
  INDEX idx_logradouro (logradouro),
  INDEX idx_bairro (bairro),
  INDEX idx_proprietario (proprietarioId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dados de exemplo - Usuário Admin
INSERT INTO users (openId, name, email, loginMethod, role) VALUES
('raul-heisser-001', 'Raul Heisser', 'raulheisser36@gmail.com', 'manus', 'admin');

-- Dados de exemplo - Pessoas
INSERT INTO pessoas (nome, dataNascimento, cpf, sexo, telefone, email) VALUES
('João Silva', '1985-05-15', '12345678901', 'M', '51999999999', 'joao@example.com'),
('Maria Santos', '1990-08-22', '98765432109', 'F', '51988888888', 'maria@example.com'),
('Pedro Oliveira', '1978-03-10', '11122233344', 'M', '51987654321', 'pedro@example.com'),
('Ana Costa', '1995-12-05', '55566677788', 'F', '51986543210', 'ana@example.com');

-- Dados de exemplo - Imóveis
INSERT INTO imoveis (logradouro, numero, bairro, complemento, proprietarioId) VALUES
('Rua das Flores', '123', 'Centro', 'Apto 101', 1),
('Avenida Independência', '456', 'Bom Fim', NULL, 2),
('Rua Independência', '789', 'Centro', 'Sala 202', 3),
('Avenida Brasil', '321', 'Independência', 'Apto 305', 4);

-- Índices para melhor performance
ALTER TABLE pessoas ADD FULLTEXT INDEX ft_nome (nome);
ALTER TABLE imoveis ADD FULLTEXT INDEX ft_logradouro (logradouro);

-- Configurações finais
SET FOREIGN_KEY_CHECKS=1;
COMMIT;
