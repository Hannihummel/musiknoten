create table if not exists public.music_sync (
 user_id uuid primary key references auth.users(id) on delete cascade,
 songs jsonb not null default '[]'::jsonb,
 settings jsonb not null default '{}'::jsonb,
 revision bigint not null default 0
);
alter table public.music_sync enable row level security;
create policy "own read" on public.music_sync for select to authenticated using (auth.uid() = user_id);
create policy "own insert" on public.music_sync for insert to authenticated with check (auth.uid() = user_id);
create policy "own update" on public.music_sync for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update on public.music_sync to authenticated;
