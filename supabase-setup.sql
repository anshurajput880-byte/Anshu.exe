-- Run this once in Supabase Dashboard > SQL Editor.
create table if not exists public.site_status (
  id integer primary key check (id = 1),
  status text not null default 'Coding' check (status in ('Coding','Studying','Building','Gaming','Offline')),
  message text not null default 'Building something interesting.' check (char_length(message) <= 140),
  updated_at timestamptz not null default now()
);

insert into public.site_status (id, status, message)
values (1, 'Coding', 'Building something interesting.')
on conflict (id) do nothing;

alter table public.site_status enable row level security;

drop policy if exists "Public can read site status" on public.site_status;
create policy "Public can read site status"
on public.site_status for select to anon, authenticated using (true);

drop policy if exists "Authenticated admins can insert status" on public.site_status;
create policy "Authenticated admins can insert status"
on public.site_status for insert to authenticated with check (true);

drop policy if exists "Authenticated admins can update status" on public.site_status;
create policy "Authenticated admins can update status"
on public.site_status for update to authenticated using (true) with check (true);

-- IMPORTANT: In Supabase Auth settings, disable public sign-ups.
-- Create your own admin user manually in Authentication > Users.