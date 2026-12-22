-- The automatic week menu, only for Nush Plus. An app that doesn't have it
-- yet ignores the row.
insert into public.feature_flags (key, enabled, plan_required)
values ('week_menu', true, 'plus');
