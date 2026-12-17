create table if not exists public.journal_backups (
    user_id uuid primary key references auth.users(id) on delete cascade,
    payload text not null,
    updated_at timestamptz not null default timezone('utc', now())
);

alter table public.journal_backups enable row level security;

drop policy if exists "Users can read own journal backup" on public.journal_backups;
create policy "Users can read own journal backup"
    on public.journal_backups
    for select
    to authenticated
    using ((select auth.uid()) = user_id);

drop policy if exists "Users can insert own journal backup" on public.journal_backups;
create policy "Users can insert own journal backup"
    on public.journal_backups
    for insert
    to authenticated
    with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update own journal backup" on public.journal_backups;
create policy "Users can update own journal backup"
    on public.journal_backups
    for update
    to authenticated
    using ((select auth.uid()) = user_id)
    with check ((select auth.uid()) = user_id);
