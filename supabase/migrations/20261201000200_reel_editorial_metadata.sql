-- Reel metadata, categorization and brand assignment for the redesigned work journal.
alter table public.work_posts add column if not exists tags text[] not null default '{}';
alter table public.work_posts add column if not exists posted_at date;
alter table public.work_posts add column if not exists comments text not null default '';
alter table public.work_posts add column if not exists brand_id uuid references public.brands(id) on delete set null;
create index if not exists work_posts_brand_id_idx on public.work_posts(brand_id);
create index if not exists work_posts_posted_at_idx on public.work_posts(posted_at desc);
