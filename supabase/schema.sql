-- Tabla única de la agenda: cada elemento (evento, tarea, hábito, nota, movimiento...) es una fila.
create table if not exists public.agenda_items (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  kind text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
create index if not exists agenda_items_user_kind on public.agenda_items (user_id, kind);
alter table public.agenda_items enable row level security;
create policy "agenda: leer lo mio" on public.agenda_items for select to authenticated using ((select auth.uid()) = user_id);
create policy "agenda: crear lo mio" on public.agenda_items for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "agenda: editar lo mio" on public.agenda_items for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "agenda: borrar lo mio" on public.agenda_items for delete to authenticated using ((select auth.uid()) = user_id);
-- Sincronización en tiempo real entre dispositivos
alter table public.agenda_items replica identity full;
alter publication supabase_realtime add table public.agenda_items;
-- Apartados opcionales por usuario (p. ej. 'revolut'). Solo se pueden leer los propios;
-- se activan desde el panel de Supabase, no desde la web.
create table if not exists public.agenda_flags (
  user_id uuid not null references auth.users(id) on delete cascade,
  flag text not null,
  primary key (user_id, flag)
);
alter table public.agenda_flags enable row level security;
create policy "agenda_flags: leer las mias" on public.agenda_flags for select to authenticated using ((select auth.uid()) = user_id);
