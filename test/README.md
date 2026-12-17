# test

Code that checks our code. Run it with `flutter test`.

This folder mirrors `lib/`, so the test for
`lib/features/basket/domain/market.dart` is
`test/features/basket/domain/market_test.dart`. Folders are created together
with their first test.

`test/assets/` is the one exception: it checks files in `assets/`, such as
the seed recipes.

A test file name must end in `_test.dart`, or Flutter doesn't run it.
