-- 1) Run this entire script in Supabase SQL Editor.
-- 2) Sign up both teammates in the website.
-- 3) In Supabase Authentication > Users, copy both user UUIDs.
-- 4) Replace the two UUID placeholders below and run the INSERT statement.

create table if not exists public.project_members (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null,
  member_key text not null unique check (member_key in ('a','b')),
  created_at timestamptz not null default now()
);

create table if not exists public.task_checks (
  task_id text not null,
  user_id uuid not null references auth.users(id) on delete cascade,
  completed boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key (task_id, user_id)
);

alter table public.project_members enable row level security;
alter table public.task_checks enable row level security;

grant select on public.project_members to authenticated;
grant select, insert, update on public.task_checks to authenticated;

create or replace function public.is_project_member() returns boolean
language sql security definer set search_path = public
as $$ select exists (select 1 from public.project_members where user_id = auth.uid()); $$;

create policy "Members can see team members" on public.project_members
for select to authenticated using (public.is_project_member());

create policy "Members can read team task checks" on public.task_checks
for select to authenticated using (
  public.is_project_member()
);

create policy "Members can update only their own checks" on public.task_checks
for all to authenticated using (
  user_id = auth.uid() and public.is_project_member()
) with check (
  user_id = auth.uid() and public.is_project_member()
);

-- Replace the UUID values and names after both users have signed up:
-- insert into public.project_members (user_id, display_name, member_key) values
-- ('00000000-0000-0000-0000-000000000001', 'نفر اول', 'a'),
-- ('00000000-0000-0000-0000-000000000002', 'نفر دوم', 'b');
