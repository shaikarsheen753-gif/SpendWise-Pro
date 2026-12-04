-- Run all of this in Supabase > SQL Editor > New query.
create extension if not exists pgcrypto;
create table if not exists public.profiles(id uuid primary key references auth.users(id) on delete cascade,full_name text not null default '',created_at timestamptz not null default now(),updated_at timestamptz not null default now());
create table if not exists public.expenses(id uuid primary key default gen_random_uuid(),user_id uuid not null references auth.users(id) on delete cascade,title text not null check(char_length(title) between 1 and 90),amount numeric(12,2) not null check(amount>0),category text not null check(category in('Food','Transport','Shopping','Housing','Health','Entertainment','Education','Utilities','Other')),expense_date date not null,payment_method text not null default 'UPI' check(payment_method in('Card','Cash','UPI','Bank transfer','Other')),notes text not null default '',created_at timestamptz not null default now(),updated_at timestamptz not null default now());
create index if not exists expenses_user_date_idx on public.expenses(user_id,expense_date desc);
create index if not exists expenses_user_category_idx on public.expenses(user_id,category);
alter table public.profiles enable row level security; alter table public.expenses enable row level security;
drop policy if exists "profile read own" on public.profiles; create policy "profile read own" on public.profiles for select using(auth.uid()=id);
drop policy if exists "profile insert own" on public.profiles; create policy "profile insert own" on public.profiles for insert with check(auth.uid()=id);
drop policy if exists "profile update own" on public.profiles; create policy "profile update own" on public.profiles for update using(auth.uid()=id) with check(auth.uid()=id);
drop policy if exists "expense read own" on public.expenses; create policy "expense read own" on public.expenses for select using(auth.uid()=user_id);
drop policy if exists "expense insert own" on public.expenses; create policy "expense insert own" on public.expenses for insert with check(auth.uid()=user_id);
drop policy if exists "expense update own" on public.expenses; create policy "expense update own" on public.expenses for update using(auth.uid()=user_id) with check(auth.uid()=user_id);
drop policy if exists "expense delete own" on public.expenses; create policy "expense delete own" on public.expenses for delete using(auth.uid()=user_id);
create or replace function public.handle_new_user() returns trigger language plpgsql security definer set search_path=public as $$ begin insert into public.profiles(id,full_name) values(new.id,coalesce(new.raw_user_meta_data->>'full_name','')) on conflict(id) do nothing; return new; end; $$;
drop trigger if exists on_auth_user_created on auth.users; create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_user();
create or replace function public.touch_updated_at() returns trigger language plpgsql as $$ begin new.updated_at=now(); return new; end; $$;
drop trigger if exists profiles_touch on public.profiles; create trigger profiles_touch before update on public.profiles for each row execute procedure public.touch_updated_at();
drop trigger if exists expenses_touch on public.expenses; create trigger expenses_touch before update on public.expenses for each row execute procedure public.touch_updated_at();
