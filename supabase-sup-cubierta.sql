-- ============================================================
-- CMM — Superficie cubierta en las propiedades
-- Pegar TODO este archivo en: Supabase > SQL Editor > New query > Run
--
-- Agrega la columna para distinguir la superficie total de la cubierta.
-- Las propiedades que ya estan cargadas quedan con sup_cubierta en nulo:
-- siguen mostrandose igual que antes, con un solo dato de superficie,
-- hasta que las edites y le cargues el metraje cubierto.
--
-- Es seguro correrlo mas de una vez (if not exists).
-- ============================================================

alter table public.propiedades
  add column if not exists sup_cubierta text;

comment on column public.propiedades.sup is
  'Superficie total, como texto libre (ej: "320 m2"). El metraje lo escribe quien carga.';
comment on column public.propiedades.sup_cubierta is
  'Superficie cubierta, como texto libre (ej: "180 m2"). Opcional.';

-- Las politicas de RLS son por tabla, no por columna: las que ya estan
-- creadas en supabase-setup.sql cubren la columna nueva sin tocar nada.
