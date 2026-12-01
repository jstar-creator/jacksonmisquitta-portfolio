-- Ensure the media worker's destination bucket exists in deployed Supabase projects.
-- Match the 50 MB object limit configured in the fresh-project schema.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'portfolio-media',
  'portfolio-media',
  true,
  52428800,
  array[
    'image/jpeg', 'image/png', 'image/webp', 'image/gif',
    'video/mp4', 'video/webm',
    'application/zip', 'application/x-zip-compressed',
    'application/octet-stream', 'application/x-msdownload',
    'application/pdf', 'application/json', 'text/plain'
  ]
)
on conflict (id) do update
set
  name = excluded.name,
  public = true,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;
