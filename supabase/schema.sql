-- Costmers database. Run this once in Supabase: SQL Editor > New query > paste > Run.

create table if not exists public.customers (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  status text not null default 'Found',
  follow date,
  linkedin text,
  work text,
  price numeric default 0,
  site text,
  notes text,
  source text,
  won_on date,
  created timestamptz default now(),
  updated timestamptz default now()
);

create table if not exists public.tasks (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  owner text not null default 'CTO',
  status text not null default 'To do',
  due date,
  customer uuid references public.customers(id) on delete set null,
  notes text,
  done_on date,
  created timestamptz default now(),
  updated timestamptz default now()
);

create table if not exists public.files (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  asset text not null,          -- path of the file in the "files" storage bucket
  size bigint,
  type text,
  customer uuid references public.customers(id) on delete set null,
  added date default current_date
);

-- Newer Supabase projects do not grant table access by default.
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.customers, public.tasks, public.files to authenticated;

-- Only signed-in team members can read or change anything.
alter table public.customers enable row level security;
alter table public.tasks enable row level security;
alter table public.files enable row level security;

create policy "team full access" on public.customers for all to authenticated using (true) with check (true);
create policy "team full access" on public.tasks for all to authenticated using (true) with check (true);
create policy "team full access" on public.files for all to authenticated using (true) with check (true);

-- Live updates between you and your team.
alter publication supabase_realtime add table public.customers, public.tasks, public.files;

-- Private storage bucket for uploaded files (50 MB per file).
insert into storage.buckets (id, name, public, file_size_limit)
values ('files', 'files', false, 52428800)
on conflict (id) do nothing;

create policy "team read files" on storage.objects for select to authenticated using (bucket_id = 'files');
create policy "team upload files" on storage.objects for insert to authenticated with check (bucket_id = 'files');
create policy "team delete files" on storage.objects for delete to authenticated using (bucket_id = 'files');
