# photos

Dish photos from our server.

- `PhotoSize`: the two sizes the server has.
- `photoSourceProvider`: turns a file name and a size into a picture.
- `PhotoCache`: the photos saved on the phone, with a limit. A saved photo is
  used for 30 days without asking the server (`LongKeptFiles`). A replaced one
  gets a new address (`?v=2`), so it comes at once.
- `PhotoAttempt`: the one clock that tries missing photos again.

Widgets show them with `CatalogPhoto` (`core/widgets/`).
