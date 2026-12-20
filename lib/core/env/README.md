# env

Reads the settings passed in when the app starts, with
`flutter run --dart-define-from-file=env/dev.json`. F5 in VS Code does it by
itself (`.vscode/launch.json`).

`env/dev.json` is ignored by git. It looks like this, with the values from the
Supabase project's API settings:

```json
{
  "SUPABASE_URL": "https://<project>.supabase.co",
  "SUPABASE_PUBLISHABLE_KEY": "sb_publishable_…"
}
```

Only the *publishable* key goes there. A secret key or password never goes into
the app.
