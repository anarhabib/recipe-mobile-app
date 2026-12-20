-- Switches for features: on, off or only for Plus, without a new app version.
-- `key` is the code of a `Feature` in lib/core/flags/feature.dart. A feature
-- without a row is off.

create table public.feature_flags (
  key text primary key check (key ~ '^[a-z0-9_]+$'),
  enabled boolean not null default false,
  plan_required text not null default 'free'
    check (plan_required in ('free', 'plus')),
  -- Older apps keep the feature off. Null means every version.
  min_app_version text check (min_app_version ~ '^\d+\.\d+\.\d+$')
);

-- Everyone may read it, also without an account, so never write a secret
-- here. Nobody can change it from the app.
alter table public.feature_flags enable row level security;

create policy "Everyone reads the feature flags"
  on public.feature_flags for select to anon, authenticated using (true);

revoke all on public.feature_flags from anon, authenticated;
grant select on public.feature_flags to anon, authenticated;

insert into public.feature_flags (key) values ('ordering');
