-- NurseCare demo database (Supabase)
-- PERHATIAN: kebijakan ini membuat data dapat dibaca/ditulis publik.
-- Gunakan hanya data dummy untuk latihan. Jangan simpan data pasien nyata.
create table if not exists public.nursing_records (
  id uuid primary key,
  patient_name text,
  record jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
alter table public.nursing_records enable row level security;
drop policy if exists "Public can read demo records" on public.nursing_records;
drop policy if exists "Public can insert demo records" on public.nursing_records;
drop policy if exists "Public can update demo records" on public.nursing_records;
drop policy if exists "Public can delete demo records" on public.nursing_records;
create policy "Public can read demo records" on public.nursing_records for select to anon, authenticated using (true);
create policy "Public can insert demo records" on public.nursing_records for insert to anon, authenticated with check (true);
create policy "Public can update demo records" on public.nursing_records for update to anon, authenticated using (true) with check (true);
create policy "Public can delete demo records" on public.nursing_records for delete to anon, authenticated using (true);
