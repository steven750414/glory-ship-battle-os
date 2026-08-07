create table if not exists public.weekly_reports (
 id uuid primary key default gen_random_uuid(), member text not null, week_start date not null,
 warm integer not null default 0 check (warm>=0), invite integer not null default 0 check (invite>=0),
 guide integer not null default 0 check (guide>=0), workshop integer not null default 0 check (workshop>=0),
 rich integer not null default 0 check (rich>=0), note text not null default '', help_needed text not null default '',
 created_at timestamptz not null default now(), updated_at timestamptz not null default now(), unique(member,week_start)
);
alter table public.weekly_reports enable row level security;
create policy "public read" on public.weekly_reports for select using (true);
create policy "public insert" on public.weekly_reports for insert with check (true);
create policy "public update" on public.weekly_reports for update using (true) with check (true);
