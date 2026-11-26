create table if not exists public.savings_state (
  user_id uuid primary key references auth.users (id) on delete cascade,
  target bigint not null check (target > 0),
  current bigint not null check (current >= 0),
  transactions jsonb not null default '[]'::jsonb
    check (jsonb_typeof(transactions) = 'array'),
  updated_at timestamptz not null default now()
);

alter table public.savings_state enable row level security;

drop policy if exists "Users can read their own savings" on public.savings_state;
create policy "Users can read their own savings"
  on public.savings_state for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users can create their own savings" on public.savings_state;
create policy "Users can create their own savings"
  on public.savings_state for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update their own savings" on public.savings_state;
create policy "Users can update their own savings"
  on public.savings_state for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

revoke all on public.savings_state from anon;
grant select, insert, update on public.savings_state to authenticated;
