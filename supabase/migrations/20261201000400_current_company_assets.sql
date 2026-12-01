alter table public.site_settings
  add column if not exists current_company_logo_url text not null default '',
  add column if not exists current_company_setup_image_url text not null default '';

notify pgrst, 'reload schema';
