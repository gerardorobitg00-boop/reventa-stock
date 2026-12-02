-- Ejecutar una vez en Supabase: SQL Editor > New query > Run
create table if not exists public.records (
  user_id uuid not null references auth.users(id) on delete cascade,
  kind text not null check (kind in ('product', 'sale', 'meta')),
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, kind, id)
);

alter table public.records enable row level security;

create policy "solo mis datos" on public.records
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

alter table public.records replica identity full;
alter publication supabase_realtime add table public.records;
