-- ======================================================================
-- SCRIPT 03: CONSULTAS E RELATÓRIOS (SELECT)
-- ======================================================================
USE JapaCustom_DB;

-- 1. Listar todos os clientes e seus carros (JOIN Simples)
SELECT c.nome AS Cliente, v.modelo, v.placa
FROM CLIENTE c
JOIN VEICULO v ON c.id_cliente = v.id_cliente;

-- 2. Consultar Ordens de Serviço "Em Andamento" com detalhes (JOIN Complexo)
SELECT os.id_os, c.nome AS Cliente, v.modelo, f.nome AS Mecanico, os.status_os
FROM ORDEM_SERVICO os
JOIN VEICULO v ON os.id_veiculo = v.id_veiculo
JOIN CLIENTE c ON v.id_cliente = c.id_cliente
JOIN FUNCIONARIO f ON os.id_funcionario_mecanico = f.id_funcionario
WHERE os.status_os = 'Em Andamento';

-- 3. Ver quais peças estão com estoque baixo (WHERE + ORDER BY)
SELECT nome_peca, qtd_estoque, valor_unitario
FROM PECA
WHERE qtd_estoque <= 10
ORDER BY qtd_estoque ASC;

-- 4. Valor total gasto em peças na OS número 1 (Calculado)
SELECT p.nome_peca, ip.quantidade_usada, p.valor_unitario, 
       (ip.quantidade_usada * p.valor_unitario) AS subtotal
FROM ITENS_PECA_OS ip
JOIN PECA p ON ip.id_peca = p.id_peca
WHERE ip.id_os = 1;
