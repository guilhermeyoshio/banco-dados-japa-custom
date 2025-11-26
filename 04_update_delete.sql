-- ======================================================================
-- SCRIPT 04: MANIPULAÇÃO DE DADOS (UPDATE / DELETE)
-- ======================================================================
USE JapaCustom_DB;

-- --- UPDATES (Alterar Dados) ---

-- 1. Finalizar a OS 1 (Mudar status e data)
UPDATE ORDEM_SERVICO 
SET status_os = 'Concluído', data_conclusao_efetiva = CURDATE() 
WHERE id_os = 1;

-- 2. Reajuste de 10% na mão de obra de 'Legalização'
UPDATE SERVICO 
SET valor_mao_de_obra = valor_mao_de_obra * 1.10 
WHERE nome_servico LIKE '%Legalização%';

-- 3. Corrigir telefone do Roberto
UPDATE CLIENTE 
SET telefone = '4799999-8888' 
WHERE email = 'beto.santos@email.com';


-- --- DELETES (Apagar Dados) ---

-- 1. Remover a peça 'Bolsa de Ar' da lista de materiais da OS 1
DELETE FROM ITENS_PECA_OS 
WHERE id_os = 1 AND id_peca = 2;

-- 2. Apagar o serviço de 'Revisão' (que nunca foi usado)
DELETE FROM SERVICO 
WHERE id_servico = 4;

-- 3. Cancelar/Apagar um pagamento
DELETE FROM PAGAMENTO 
WHERE id_pagamento = 1;
