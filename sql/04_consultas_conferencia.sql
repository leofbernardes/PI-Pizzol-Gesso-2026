-- Somente consultas: nao modificam registros.
SELECT 'clientes' AS tabela, COUNT(*) AS registros FROM public.clientes
UNION ALL SELECT 'servicos', COUNT(*) FROM public.servicos
UNION ALL SELECT 'orcamentos', COUNT(*) FROM public.orcamentos
UNION ALL SELECT 'itens_orcamento', COUNT(*) FROM public.itens_orcamento
UNION ALL SELECT 'pagamentos', COUNT(*) FROM public.pagamentos;

SELECT COUNT(*) AS quantidade_orcamentos,
       SUM(valor_total) AS total_orcado,
       SUM(total_pago) AS total_recebido,
       SUM(saldo_pendente) AS saldo_pendente,
       SUM(valor_total) - SUM(total_pago) - SUM(saldo_pendente) AS diferenca
FROM public.vw_resumo_orcamentos;

SELECT status, COUNT(*) AS quantidade_orcamentos
FROM public.vw_resumo_orcamentos
GROUP BY status
ORDER BY quantidade_orcamentos DESC, status;

SELECT id_orcamento, orcamento, status, valor_total, total_pago, saldo_pendente
FROM public.vw_resumo_orcamentos
ORDER BY orcamento;

-- Conferencia de um grupo filtrado no dashboard.
SELECT COUNT(*) AS quantidade, SUM(valor_total) AS total,
       SUM(total_pago) AS recebido, SUM(saldo_pendente) AS saldo
FROM public.vw_resumo_orcamentos
WHERE status = 'Finalizado';
