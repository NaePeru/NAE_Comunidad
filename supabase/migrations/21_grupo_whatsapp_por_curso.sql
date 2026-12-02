-- ============================================================================
-- MIGRACIÓN 21 — Grupo de WhatsApp por curso
-- Cada curso puede tener su propio grupo de WhatsApp. El sistema lo usa
-- automáticamente en: correo de bienvenida, pantalla de pago y avisos.
--
-- EJECUTAR EN: Supabase → SQL Editor → pegar TODO → Run
-- ============================================================================

alter table public.courses
  add column if not exists grupo_whatsapp text;

-- grupos actuales (Power BI N1 y N2 comparten el grupo del curso)
update public.courses set grupo_whatsapp = 'https://chat.whatsapp.com/DQnqos5PkyrC1Ty4drotY6'
  where slug in ('power-bi-acelerado', 'power-bi-nivel-2-intermedio', 'power-pivot-excel');

select 'Migracion 21 OK: grupo_whatsapp agregado' as resultado;
