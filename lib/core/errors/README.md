# errors

What happens when something fails.

- `Failure`: what went wrong (`DataFailure`, `NetworkFailure`,
  `NotFoundFailure`). It holds
  no text for the user: each screen turns the failure's type into a message
  from the ARB files, in the current language.
- `Result<T>`: either `Ok` with a value, or `Err` with a `Failure`. Read it
  with a `switch`.

Repositories return a `Result<T>`, so exceptions never reach a widget.
