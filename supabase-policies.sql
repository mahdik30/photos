-- در Supabase یک Bucket با نام photos بساز و Public را روشن کن.
-- سپس این policyها را در SQL Editor اجرا کن:

create policy "Anyone can list photos"
on storage.objects for select
to anon
using (bucket_id = 'photos');

create policy "Anyone can upload photos"
on storage.objects for insert
to anon
with check (
  bucket_id = 'photos'
  and (storage.extension(name)) in
  ('jpg','jpeg','png','gif','webp','bmp','heic','heif')
);
