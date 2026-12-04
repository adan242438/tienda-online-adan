-- Tienda Online Adan: configuración inicial Supabase
-- Ejecutá todo este archivo en Supabase Dashboard > SQL Editor > New query > Run.
-- La tabla es pública para lectura. Solo cada usuario anónimo autenticado puede crear,
-- modificar o borrar sus propias publicaciones. La ubicación pública debe ser ciudad/zona,
-- nunca una dirección particular exacta.

create extension if not exists pgcrypto;

create table if not exists public.listings (
  id uuid primary key default gen_random_uuid(),
  seller_id uuid not null references auth.users(id) on delete cascade,
  seller_name text not null check (char_length(seller_name) between 1 and 80),
  seller_whatsapp text not null check (seller_whatsapp ~ '^[0-9]{8,20}$'),
  title text not null check (char_length(title) between 1 and 100),
  category text not null check (char_length(category) between 1 and 50),
  price numeric(14,2) not null default 0 check (price >= 0),
  description text not null check (char_length(description) between 1 and 1200),
  location text not null check (char_length(location) between 1 and 100),
  shipping text not null default '' check (char_length(shipping) <= 160),
  images text[] not null default '{}',
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (cardinality(images) <= 4)
);

create index if not exists listings_active_created_idx
  on public.listings (active, created_at desc);

alter table public.listings enable row level security;
grant select on public.listings to anon, authenticated;
grant insert, update, delete on public.listings to authenticated;

drop policy if exists "Anyone can read active listings" on public.listings;
create policy "Anyone can read active listings"
  on public.listings for select to anon, authenticated
  using (active = true);

drop policy if exists "Authenticated users create own listings" on public.listings;
create policy "Authenticated users create own listings"
  on public.listings for insert to authenticated
  with check (auth.uid() = seller_id);

drop policy if exists "Owners update own listings" on public.listings;
create policy "Owners update own listings"
  on public.listings for update to authenticated
  using (auth.uid() = seller_id)
  with check (auth.uid() = seller_id);

drop policy if exists "Owners delete own listings" on public.listings;
create policy "Owners delete own listings"
  on public.listings for delete to authenticated
  using (auth.uid() = seller_id);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('marketplace-listings', 'marketplace-listings', true, 5242880, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set public = true, file_size_limit = 5242880,
  allowed_mime_types = array['image/jpeg','image/png','image/webp'];

drop policy if exists "Public can view marketplace listing photos" on storage.objects;
create policy "Public can view marketplace listing photos"
  on storage.objects for select to anon, authenticated
  using (bucket_id = 'marketplace-listings');

drop policy if exists "Users upload own marketplace listing photos" on storage.objects;
create policy "Users upload own marketplace listing photos"
  on storage.objects for insert to authenticated
  with check (bucket_id = 'marketplace-listings' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Users delete own marketplace listing photos" on storage.objects;
create policy "Users delete own marketplace listing photos"
  on storage.objects for delete to authenticated
  using (bucket_id = 'marketplace-listings' and (storage.foldername(name))[1] = auth.uid()::text);
