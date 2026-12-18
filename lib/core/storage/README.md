# storage

Saves small things on the phone, so they survive a restart.

- `LocalStore`: read, write a text under a `StoreKey`. Features use only this.
- `HiveLocalStore`: the real one, opened in `bootstrap.dart`.
- `MemoryLocalStore`: forgets everything on restart. Tests use it, and the app
  falls back to it when the phone's storage can't be opened.
- `localStoreProvider`: which of the two the app uses.

Only `data/` code and notifiers use the store. Widgets never do.
