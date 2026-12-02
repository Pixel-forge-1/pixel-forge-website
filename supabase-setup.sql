-- Pixel Forge V2: run this in the Supabase SQL editor.
-- Creates public site content, admin allow-list, and public media storage.
create extension if not exists pgcrypto;

create table if not exists public.site_content (
  id text primary key default 'main',
  content jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.site_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.site_content enable row level security;
alter table public.site_admins enable row level security;

drop policy if exists "Public can read site content" on public.site_content;
create policy "Public can read site content"
on public.site_content for select using (true);

drop policy if exists "Admins can insert site content" on public.site_content;
create policy "Admins can insert site content"
on public.site_content for insert with check (
  exists (select 1 from public.site_admins a where a.user_id = auth.uid())
);

drop policy if exists "Admins can update site content" on public.site_content;
create policy "Admins can update site content"
on public.site_content for update using (
  exists (select 1 from public.site_admins a where a.user_id = auth.uid())
) with check (
  exists (select 1 from public.site_admins a where a.user_id = auth.uid())
);

drop policy if exists "Admins can read admin list" on public.site_admins;
create policy "Admins can read admin list"
on public.site_admins for select using (auth.uid() = user_id);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('portfolio-media','portfolio-media',true,10485760,
  array['image/jpeg','image/png','image/webp','image/gif','image/svg+xml'])
on conflict (id) do update set public = true, file_size_limit = 10485760;

drop policy if exists "Public can view portfolio media" on storage.objects;
create policy "Public can view portfolio media"
on storage.objects for select using (bucket_id = 'portfolio-media');

drop policy if exists "Admins can upload portfolio media" on storage.objects;
create policy "Admins can upload portfolio media"
on storage.objects for insert with check (
  bucket_id = 'portfolio-media' and
  exists (select 1 from public.site_admins a where a.user_id = auth.uid())
);

drop policy if exists "Admins can update portfolio media" on storage.objects;
create policy "Admins can update portfolio media"
on storage.objects for update using (
  bucket_id = 'portfolio-media' and
  exists (select 1 from public.site_admins a where a.user_id = auth.uid())
);

drop policy if exists "Admins can delete portfolio media" on storage.objects;
create policy "Admins can delete portfolio media"
on storage.objects for delete using (
  bucket_id = 'portfolio-media' and
  exists (select 1 from public.site_admins a where a.user_id = auth.uid())
);

-- After creating your first Auth user, add its UUID to the allow-list:
-- insert into public.site_admins(user_id) values ('YOUR_AUTH_USER_UUID');
