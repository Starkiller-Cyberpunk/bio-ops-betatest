-- Execute este SQL no SQL Editor do Supabase para criar a tabela de perfis com RLS
create table if not exists public.bio_ops_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state_json jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.bio_ops_profiles enable row level security;

create policy "Users can view own bio_ops profile"
  on public.bio_ops_profiles for select
  using (auth.uid() = user_id);

create policy "Users can insert own bio_ops profile"
  on public.bio_ops_profiles for insert
  with check (auth.uid() = user_id);

create policy "Users can update own bio_ops profile"
  on public.bio_ops_profiles for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
