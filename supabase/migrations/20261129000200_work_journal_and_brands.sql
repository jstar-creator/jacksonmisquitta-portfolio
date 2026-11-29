-- CMS foundations for a private work journal and brand credits.
create table if not exists public.work_posts (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  caption text not null default '',
  instagram_url text not null default '',
  video_url text not null default '',
  poster_url text not null default '',
  start_seconds numeric(10,3) not null default 0,
  end_seconds numeric(10,3),
  published boolean not null default false,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint work_posts_clip_range check (end_seconds is null or end_seconds > start_seconds)
);
create table if not exists public.brands (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  website_url text not null default '',
  source_url text not null default '',
  logo_url text not null default '',
  published boolean not null default false,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.work_posts enable row level security;
alter table public.brands enable row level security;
drop policy if exists "Published work posts are public" on public.work_posts;
create policy "Published work posts are public" on public.work_posts for select using (published = true);
drop policy if exists "Admins manage work posts" on public.work_posts;
create policy "Admins manage work posts" on public.work_posts for all to authenticated using (public.is_portfolio_admin()) with check (public.is_portfolio_admin());
drop policy if exists "Published brands are public" on public.brands;
create policy "Published brands are public" on public.brands for select using (published = true);
drop policy if exists "Admins manage brands" on public.brands;
create policy "Admins manage brands" on public.brands for all to authenticated using (public.is_portfolio_admin()) with check (public.is_portfolio_admin());
