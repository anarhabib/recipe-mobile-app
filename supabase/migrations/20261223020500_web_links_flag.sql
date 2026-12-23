-- Links to our website: recipe pages, invitations, privacy and terms. Off
-- until the site is online (web/README.md).
insert into public.feature_flags (key, enabled)
values ('web_links', false)
on conflict (key) do nothing;
