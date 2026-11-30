-- PIZZOL | Etapa 1: ampliar a tabela clientes JÁ EXISTENTE.
-- Seguro para a situação mostrada no pgAdmin: preserva os registros existentes.
-- Execute somente no banco pizzol_gesso, no Query Tool do pgAdmin.

BEGIN;
DO $$
BEGIN
  IF current_database() <> 'pizzol_gesso' THEN
    RAISE EXCEPTION 'Banco incorreto: abra o Query Tool em pizzol_gesso.';
  END IF;
END;
$$;

ALTER TABLE public.clientes
  ADD COLUMN IF NOT EXISTS cliente_uuid UUID,
  ADD COLUMN IF NOT EXISTS codigo VARCHAR(20),
  ADD COLUMN IF NOT EXISTS rua VARCHAR(120),
  ADD COLUMN IF NOT EXISTS numero VARCHAR(20),
  ADD COLUMN IF NOT EXISTS cidade VARCHAR(60),
  ADD COLUMN IF NOT EXISTS cep VARCHAR(8),
  ADD COLUMN IF NOT EXISTS observacoes VARCHAR(300);

-- O front-end usa UUID como id; conservamos id_cliente INTEGER como PK relacional.
UPDATE public.clientes
SET cliente_uuid = gen_random_uuid()
WHERE cliente_uuid IS NULL;
ALTER TABLE public.clientes
  ALTER COLUMN cliente_uuid SET DEFAULT gen_random_uuid(),
  ALTER COLUMN cliente_uuid SET NOT NULL;

-- O código visual (ex.: '001') não é o UUID nem a chave primária.
UPDATE public.clientes
SET codigo = lpad(id_cliente::text, 3, '0')
WHERE codigo IS NULL;

CREATE UNIQUE INDEX IF NOT EXISTS uq_clientes_uuid ON public.clientes(cliente_uuid);
CREATE UNIQUE INDEX IF NOT EXISTS uq_clientes_codigo ON public.clientes(codigo);

COMMIT;

-- Confira. A linha já cadastrada continuará existindo.
SELECT id_cliente, cliente_uuid, codigo, nome, telefone, rua, numero, cidade,
       cep, endereco, observacoes, ativo
FROM public.clientes ORDER BY id_cliente;
