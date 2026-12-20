# profile

The Profile tab: the app's language, the account, the way to Favorites (which
live in `features/recipes/`) and to the pantry, and the photo credits that the
photos' licenses require. Goals join it in a later task.

**Account.** `AccountStore` says who is signed in; `AccountRepository` talks to
the server. Signing in is optional. The pages are sign-in, picking the
`@name`, a new password, and the account itself. What to set up in Supabase is
in `supabase/README.md`.

**Credits.** Read from `assets/images/recipes/CREDITS.md`, which ships with the
app.

There is no HTML design; see `docs/DESIGN.md` §5.
