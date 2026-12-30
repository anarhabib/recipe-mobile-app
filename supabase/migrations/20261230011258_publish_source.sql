-- Publishing a recipe that someone let us use: its page names them
-- (`source.covers`), and their photo needs their permission
-- (`photo.permission`) instead of a Creative Commons license.

-- The page that says why we may show the photo, or null.
create function public.photo_license_url(p_photo jsonb)
returns text
language sql
immutable
set search_path = ''
as $$
  select case
    when p_photo ->> 'permission' = 'true' then p_photo ->> 'source_url'
    else public.license_url(p_photo ->> 'license')
  end;
$$;

create or replace function public.check_photo(p_id text, p jsonb)
returns void
language plpgsql
set search_path = ''
as $$
begin
  if (
    select count(*) from storage.objects
    where bucket_id = 'catalog-photos'
      and name in ('card/' || p_id || '.jpg', 'full/' || p_id || '.jpg')
  ) <> 2 then raise exception 'no_photo'; end if;
  if p #>> '{photo,own}' is distinct from 'true'
    and public.photo_license_url(p -> 'photo') is null
  then raise exception 'license'; end if;
end;
$$;

create or replace function public.publish_credit(p_id text, p jsonb)
returns void
language plpgsql
set search_path = ''
as $$
begin
  if p #>> '{source,covers}' is not null then
    update public.recipes set
      credit_name = p #>> '{source,name}',
      credit_url = p #>> '{source,url}',
      credit_covers = p #>> '{source,covers}'
    where id = p_id;
  end if;

  if coalesce(p #>> '{photo,url}', '') = ''
    or p #>> '{photo,own}' = 'true'
  then return; end if;

  insert into public.photo_credits (
    recipe_id, title, source_url, author, license, license_url
  )
  values (
    p_id,
    coalesce(nullif(p #>> '{photo,title}', ''), p #>> '{recipe,title,en}'),
    p #>> '{photo,source_url}',
    (p #>> '{photo,author}')
      || coalesce(' (' || nullif(p #>> '{photo,changes}', '') || ')', '')
      || case when (p #>> '{photo,ai_edited}')::boolean then ' (AI edit)'
        else '' end,
    p #>> '{photo,license}',
    public.photo_license_url(p -> 'photo')
  );
end;
$$;

revoke execute on function public.photo_license_url(jsonb)
  from public, anon, authenticated;
