-- =========================================================
-- Tune IL årshjul – steg 7: hold databasen våken
--
-- Kjøres ÉN gang i Supabase: SQL Editor → New query → lim inn → Run.
-- Trygt å kjøre på nytt.
--
-- Hvorfor: GitHub-jobben «Hold Supabase våken» spurte tidligere en tabell
-- uten innlogging. Tilgangsreglene stoppet spørringen før den nådde
-- databasen, og Supabase satte prosjektet på pause i desember 2026.
-- Denne funksjonen kjører en ekte spørring mot databasen, men gir
-- ikke ut noe annet enn et klokkeslett.
-- =========================================================

create or replace function public.ping()
returns timestamptz
language sql
security definer
set search_path = public
as $$
  select now() from (select count(*) from public.units) as sjekk;
$$;

revoke all on function public.ping() from public;
grant execute on function public.ping() to anon, authenticated;
