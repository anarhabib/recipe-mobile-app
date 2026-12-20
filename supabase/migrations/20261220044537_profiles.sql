-- One row per account. It is made when the user picks their @name, right
-- after the first sign-in. Until then the account has no row.

create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  -- The same rule is in lib/features/profile/domain/services/handle_rules.dart.
  handle text not null unique
    constraint profiles_handle_form check (handle ~ '^[a-z][a-z0-9_]{2,19}$')
    constraint profiles_handle_reserved check (
      handle not in (
        'admin', 'administrator', 'moderator', 'nush', 'nush_app', 'nushapp',
        'official', 'support', 'help', 'root', 'system'
      )
    ),
  plan text not null default 'free' check (plan in ('free', 'plus')),
  plan_until timestamptz,
  trust_level text not null default 'new'
    check (trust_level in ('new', 'trusted')),
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

create policy "Users read their own profile"
  on public.profiles for select to authenticated
  using ((select auth.uid()) = id);

create policy "Users make their own profile"
  on public.profiles for insert to authenticated
  with check ((select auth.uid()) = id);

-- RLS works on rows, so the columns are protected here: the app can only
-- write the id and the name. The plan and the trust level keep their
-- defaults until the server changes them.
revoke all on public.profiles from anon, authenticated;
grant select on public.profiles to authenticated;
grant insert (id, handle) on public.profiles to authenticated;

-- Deletes the account of whoever calls it, and nobody else's. The profile
-- goes with it. "security definer" lets it touch auth.users, which the app
-- itself can't.
create function public.delete_my_account()
returns void
language sql
security definer
set search_path = ''
as $$
  delete from auth.users where id = (select auth.uid());
$$;

revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;

-- The two extra ways to sign in. Off until their keys are in Supabase.
insert into public.feature_flags (key)
values ('google_sign_in'), ('apple_sign_in');
