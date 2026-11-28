-- MIGRAÇÃO RGVE: DAP opcional, preços por marca e categorias
-- Execute uma vez no SQL Editor do Supabase do projeto já existente.
-- É idempotente: pode ser executada novamente sem apagar os dados cadastrados.

alter table public.plants
  alter column dap drop not null;

alter table public.plants
  add column if not exists price_vale numeric(12,2),
  add column if not exists price_rony numeric(12,2),
  add column if not exists categories text[],
  add column if not exists category text,
  add column if not exists subcategory text;

-- Migra o preço antigo para as duas marcas sem sobrescrever preços já definidos.
update public.plants
set price_vale = coalesce(price_vale, price, 0),
    price_rony = coalesce(price_rony, price, 0),
    categories = coalesce(
      nullif(categories, array[]::text[]),
      case when category is not null then array[category]::text[]
           else array['Planta']::text[] end
    );

alter table public.plants
  alter column price_vale set default 0,
  alter column price_rony set default 0,
  alter column categories set default array['Planta']::text[],
  alter column price_vale set not null,
  alter column price_rony set not null,
  alter column categories set not null;

-- Mantém price sincronizado com o valor da Vale para compatibilidade
-- com versões antigas do sistema que ainda leem a coluna price.
update public.plants
set price = price_vale
where price is distinct from price_vale;
