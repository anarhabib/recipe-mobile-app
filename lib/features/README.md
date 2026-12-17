# features

One folder for each thing the user does. A feature has up to three layers:

- `presentation/`: shows things (screens, widgets, providers).
- `domain/`: decides things (plain Dart, no Flutter UI).
- `data/`: fetches and stores things.

Imports point inward only: presentation → domain ← data. A feature skips a
layer it doesn't need, and never imports another feature's `presentation/`.

`recipes/` is the full example. In the other features, a layer folder is
created together with its first file.
