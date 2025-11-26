-- ======================================================================
-- SCRIPT DE CRIAÇÃO DO BANCO DE DADOS (DDL) - JAPA CUSTOM
-- ======================================================================

-- 1. Apaga o banco anterior (se existir) e cria um novo.
DROP DATABASE IF EXISTS JapaCustom_DB;
CREATE DATABASE JapaCustom_DB;

-- 2. Seleciona o banco que acabamos de criar.
USE JapaCustom_DB;

-- 3. Criação das tabelas "principais"

-- Tabela CLIENTE
CREATE TABLE CLIENTE (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(15),
    email VARCHAR(100) UNIQUE
);

-- Tabela FUNCIONARIO
CREATE TABLE FUNCIONARIO (
    id_funcionario INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    cargo VARCHAR(50) NOT NULL
);

-- Tabela SERVICO
CREATE TABLE SERVICO (
    id_servico INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    nome_servico VARCHAR(100) NOT NULL,
    descricao TEXT,
    valor_mao_de_obra DECIMAL(10, 2)
);

-- Tabela PECA
CREATE TABLE PECA (
    id_peca INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    nome_peca VARCHAR(100) NOT NULL,
    descricao TEXT,
    valor_unitario DECIMAL(10, 2) NOT NULL,
    qtd_estoque INT NOT NULL DEFAULT 0
);

-- 4. Criação das tabelas "dependentes" (com FKs)

-- Tabela VEICULO
CREATE TABLE VEICULO (
    id_veiculo INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    placa VARCHAR(7) NOT NULL UNIQUE,
    modelo VARCHAR(50) NOT NULL,
    ano SMALLINT,
    cor VARCHAR(30),
    id_cliente INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente)
);

-- Tabela ORDEM_SERVICO
CREATE TABLE ORDEM_SERVICO (
    id_os INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    data_abertura DATE NOT NULL,
    data_conclusao_prevista DATE,
    data_conclusao_efetiva DATE,
    status_os VARCHAR(30) NOT NULL,
    observacoes TEXT,
    id_veiculo INT NOT NULL,
    id_funcionario_atendente INT NOT NULL,
    id_funcionario_mecanico INT,
    FOREIGN KEY (id_veiculo) REFERENCES VEICULO(id_veiculo),
    FOREIGN KEY (id_funcionario_atendente) REFERENCES FUNCIONARIO(id_funcionario),
    FOREIGN KEY (id_funcionario_mecanico) REFERENCES FUNCIONARIO(id_funcionario)
);

-- Tabela PAGAMENTO
CREATE TABLE PAGAMENTO (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    data_pagamento DATE NOT NULL,
    valor_pago DECIMAL(10, 2) NOT NULL,
    metodo_pagamento VARCHAR(50) NOT NULL,
    id_os INT NOT NULL,
    FOREIGN KEY (id_os) REFERENCES ORDEM_SERVICO(id_os)
);

-- Tabela ITENS_SERVICO_OS
CREATE TABLE ITENS_SERVICO_OS (
    id_os INT NOT NULL,
    id_servico INT NOT NULL,
    PRIMARY KEY (id_os, id_servico),
    FOREIGN KEY (id_os) REFERENCES ORDEM_SERVICO(id_os),
    FOREIGN KEY (id_servico) REFERENCES SERVICO(id_servico)
);

-- Tabela ITENS_PECA_OS
CREATE TABLE ITENS_PECA_OS (
    id_os INT NOT NULL,
    id_peca INT NOT NULL,
    quantidade_usada INT NOT NULL,
    PRIMARY KEY (id_os, id_peca),
    FOREIGN KEY (id_os) REFERENCES ORDEM_SERVICO(id_os),
    FOREIGN KEY (id_peca) REFERENCES PECA(id_peca)
);
