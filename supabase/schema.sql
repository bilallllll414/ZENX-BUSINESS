-- ZENX BUSINESS DATABASE

create table if not exists public.zenx_app_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.zenx_app_state enable row level security;

drop policy if exists "Users can read own ZENX state" on public.zenx_app_state;
drop policy if exists "Users can insert own ZENX state" on public.zenx_app_state;
drop policy if exists "Users can update own ZENX state" on public.zenx_app_state;

create policy "Users can read own ZENX state"
on public.zenx_app_state
for select to authenticated
using (auth.uid() = user_id);

create policy "Users can insert own ZENX state"
on public.zenx_app_state
for insert to authenticated
with check (auth.uid() = user_id);

create policy "Users can update own ZENX state"
on public.zenx_app_state
for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
