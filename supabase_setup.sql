-- Run in Supabase SQL Editor. Never disable RLS.
create table if not exists public.tracker_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.tracker_state enable row level security;
revoke all on public.tracker_state from anon;
grant select, insert, update on public.tracker_state to authenticated;
drop policy if exists "read own tracker" on public.tracker_state;
drop policy if exists "insert own tracker" on public.tracker_state;
drop policy if exists "update own tracker" on public.tracker_state;
create policy "read own tracker" on public.tracker_state for select to authenticated using ((select auth.uid()) = user_id);
create policy "insert own tracker" on public.tracker_state for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "update own tracker" on public.tracker_state for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create or replace function public.touch_tracker_updated_at() returns trigger language plpgsql as $$ begin new.updated_at=now(); return new; end $$;
drop trigger if exists tracker_touch on public.tracker_state;
create trigger tracker_touch before update on public.tracker_state for each row execute function public.touch_tracker_updated_at();
