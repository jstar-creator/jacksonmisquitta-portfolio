-- Distinguish long-form YouTube embeds from downloaded short-form Reels.
alter table public.work_posts add column if not exists media_type text not null default 'reel';
create index if not exists work_posts_media_type_idx on public.work_posts(media_type);
