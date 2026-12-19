-- Painel da vida: dados próprios do painel (metas, saúde, leituras, foco, preferências)
-- e os resumos que o Duet grava (loja, Meu Planner, novidades, histórico).
-- Cole no Supabase (SQL Editor → New query) e clique em Run. Pode rodar de novo sem problema.
create table if not exists public.painel_itens (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  k text not null,          -- meta, saude, livro, foco, prefs, snap
  data jsonb not null default '{}'::jsonb,
  apagado boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.painel_itens enable row level security;
drop policy if exists "painel_itens_dono" on public.painel_itens;
create policy "painel_itens_dono" on public.painel_itens for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
drop trigger if exists painel_itens_toque on public.painel_itens;
create trigger painel_itens_toque before insert or update on public.painel_itens
  for each row execute function public.rumo_toque();
