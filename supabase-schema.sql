-- Consultants Bay database setup
-- Run this in Supabase SQL Editor. Never expose the service_role key in browser code.

create table if not exists public.inquiries (
  id bigint generated always as identity primary key,
  full_name text not null,
  phone text not null,
  email text,
  property_state text,
  property_address text,
  message text,
  created_at timestamptz not null default now()
);

alter table public.inquiries enable row level security;
drop policy if exists "Anyone can submit an inquiry" on public.inquiries;
create policy "Anyone can submit an inquiry"
  on public.inquiries for insert to anon, authenticated
  with check (
    length(trim(full_name)) between 1 and 150
    and length(trim(phone)) between 7 and 40
    and (email is null or length(email) <= 254)
    and (message is null or length(message) <= 3000)
  );
-- No SELECT policy is intentionally provided: public visitors cannot read inquiries.

create table if not exists public.claims (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  reference text,
  property_address text,
  status text not null default 'In progress',
  client_update text,
  updated_at timestamptz not null default now()
);

alter table public.claims enable row level security;
drop policy if exists "Clients can view their own claims" on public.claims;
create policy "Clients can view their own claims"
  on public.claims for select to authenticated
  using (auth.uid() = user_id);
-- Do not grant clients INSERT, UPDATE, or DELETE access.
-- Add or update claim rows only from a trusted admin workflow/server using the service role.
