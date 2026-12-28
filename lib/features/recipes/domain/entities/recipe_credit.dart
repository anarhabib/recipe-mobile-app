import 'package:freezed_annotation/freezed_annotation.dart';

part 'recipe_credit.freezed.dart';

/// Who took the photo of a recipe published from the admin panel. The photos
/// that came with the app are credited in `CREDITS.md` instead.
@freezed
abstract class RecipeCredit with _$RecipeCredit {
  const factory({
    /// What the photo is called in the credits.
    required String title,

    /// The page the photo was taken from.
    required Uri source,
    required String author,

    /// The license's short name, such as `CC BY 2.0`.
    required String license,
    required Uri licenseLink,
  }) = _RecipeCredit;
}
