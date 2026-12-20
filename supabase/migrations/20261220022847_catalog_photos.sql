-- The photos of our own recipes, in two folders: `card` and `full`.
-- Public: everyone can open a photo by its address. There is no policy for
-- writing, so nobody can upload from the app; we do it in the dashboard.
-- Photos of users (Phase 8) get their own buckets.
insert into storage.buckets (
  id, name, public, file_size_limit, allowed_mime_types
)
values (
  'catalog-photos', 'catalog-photos', true, 1048576, array['image/jpeg']
);
