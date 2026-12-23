create table if not exists public.guests (
  id bigint generated always as identity primary key,
  token text unique not null,
  guest_name text not null,
  attendance text check (attendance in ('attending','declined')),
  guest_count integer default 1 check (guest_count between 1 and 10),
  message text,
  responded_at timestamptz
);
alter table public.guests enable row level security;
-- Demo policies. For a real wedding, move writes/admin reads behind server-side auth.
create policy "demo guest read" on public.guests for select to anon using (true);
create policy "demo guest insert" on public.guests for insert to anon with check (true);
create policy "demo guest update" on public.guests for update to anon using (true) with check (true);
insert into public.guests (token,guest_name) values
('demo','Subod'),('pamod-demo','Pamod Madusanka'),('family-demo','Perera Family')
on conflict (token) do nothing;
