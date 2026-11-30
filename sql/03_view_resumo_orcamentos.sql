-- Visao consolidada para o Power BI, conforme a estrutura do projeto.
-- Pagamentos agregados antes do JOIN: evita multiplicar valores por item.
CREATE OR REPLACE VIEW public.vw_resumo_orcamentos AS
SELECT
  o.id_orcamento,
  o.codigo AS orcamento,
  c.nome AS cliente,
  o.status,
  o.total_final AS valor_total,
  COALESCE(p.total_pago, 0::numeric) AS total_pago,
  o.total_final - COALESCE(p.total_pago, 0::numeric) AS saldo_pendente
FROM public.orcamentos o
JOIN public.clientes c ON c.id_cliente = o.id_cliente
LEFT JOIN (
  SELECT id_orcamento, SUM(valor_pago) AS total_pago
  FROM public.pagamentos
  GROUP BY id_orcamento
) p ON p.id_orcamento = o.id_orcamento;
