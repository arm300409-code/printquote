-- Run once in Supabase > SQL Editor. Passwords are hashed by Supabase Auth (auth.users).
create table login_log (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users(id),
  email text not null,
  logged_in_at timestamptz not null default now()
);
alter table login_log enable row level security;
create policy "insert own login" on login_log for insert to authenticated
  with check (user_id = auth.uid() and email = auth.jwt()->>'email');
