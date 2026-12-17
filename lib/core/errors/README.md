# errors

What happens when something fails.

- `Failure`: what went wrong, with a message the user can understand.
- `Result<T>`: either a success with a value, or a `Failure`.

Repositories return a `Result<T>`, so exceptions never reach a widget.
