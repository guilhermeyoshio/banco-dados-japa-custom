-- ======================================================================
-- SCRIPT 02: POVOAMENTO DE DADOS (DML) - JAPA CUSTOM
-- ======================================================================
USE JapaCustom_DB;

-- 1. Inserindo CLIENTES
INSERT INTO CLIENTE (nome, cpf, telefone, email) VALUES
('Carlos da Silva', '111.222.333-44', '4799999-1234', 'carlos.silva@email.com'),
('Ana Pereira', '555.666.777-88', '4798888-5678', 'ana.pereira@email.com'),
('Roberto Santos', '999.888.777-66', '4797777-9999', 'beto.santos@email.com');

-- 2. Inserindo FUNCIONARIOS
INSERT INTO FUNCIONARIO (nome, cpf, cargo) VALUES
('Jorge "Japa" Takahashi', '123.456.789-00', 'Mecânico Chefe'),
('Lucas Assistente', '321.654.987-11', 'Atendente'),
('Marcos Suspensão', '741.852.963-22', 'Mecânico');

-- 3. Inserindo SERVICOS
INSERT INTO SERVICO (nome_servico, descricao, valor_mao_de_obra) VALUES
('Instalação Suspensão a Ar', 'Kit completo com gerenciamento', 1500.00),
('Chapeamento Completo', 'Proteção inferior motor e assoalho', 800.00),
('Legalização Documento', 'Serviço de despacho e vistoria', 1200.00),
('Revisão Suspensão Fixa', 'Troca de buchas e amortecedores', 400.00);

-- 4. Inserindo PECAS
INSERT INTO PECA (nome_peca, descricao, valor_unitario, qtd_estoque) VALUES
('Compressor Elétrico', 'Compressor HKI para suspensão', 850.00, 10),
('Bolsa de Ar Cônica', 'Bolsa de ar padrão fole', 250.00, 20),
('Chapa de Aço 5mm', 'Chapa para proteção de cárter', 150.00, 15),
('Bloco de Válvulas 8mm', 'Bloco para gerenciamento de ar', 600.00, 5);

-- 5. Inserindo VEICULOS (Depende de CLIENTE)
INSERT INTO VEICULO (placa, modelo, ano, cor, id_cliente) VALUES
('ABC-1234', 'VW Gol Quadrado', 1994, 'Prata', 1),
('XYZ-9876', 'Fiat Saveiro Cross', 2015, 'Branca', 2),
('JAP-0001', 'GM Chevette', 1988, 'Preto', 3);

-- 6. Inserindo ORDEM_SERVICO (Depende de VEICULO e FUNCIONARIO)
-- OS 1: Gol do Carlos (Suspensão a ar)
INSERT INTO ORDEM_SERVICO (data_abertura, data_conclusao_prevista, status_os, observacoes, id_veiculo, id_funcionario_atendente, id_funcionario_mecanico)
VALUES ('2023-10-01', '2023-10-05', 'Em Andamento', 'Cliente quer o carro zerado no chão.', 1, 2, 1);

-- OS 2: Saveiro da Ana (Chapeamento)
INSERT INTO ORDEM_SERVICO (data_abertura, data_conclusao_prevista, status_os, observacoes, id_veiculo, id_funcionario_atendente, id_funcionario_mecanico)
VALUES ('2023-10-02', '2023-10-03', 'Concluído', 'Serviço rápido.', 2, 2, 3);

-- 7. Inserindo ITENS (Relacionamento N:M)
-- Na OS 1: Serviço de Suspensão + Compressor + 4 Bolsas
INSERT INTO ITENS_SERVICO_OS (id_os, id_servico) VALUES (1, 1);
INSERT INTO ITENS_PECA_OS (id_os, id_peca, quantidade_usada) VALUES 
(1, 1, 1), 
(1, 2, 4);

-- Na OS 2: Serviço de Chapeamento + 2 Chapas de aço
INSERT INTO ITENS_SERVICO_OS (id_os, id_servico) VALUES (2, 2);
INSERT INTO ITENS_PECA_OS (id_os, id_peca, quantidade_usada) VALUES (2, 3, 2);

-- 8. Inserindo PAGAMENTO (Referente à OS 2)
INSERT INTO PAGAMENTO (data_pagamento, valor_pago, metodo_pagamento, id_os)
VALUES ('2023-10-03', 1100.00, 'PIX', 2);
