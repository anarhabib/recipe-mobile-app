import 'package:mise/core/errors/result.dart';

/// Takes the names of ingredients that aren't in our list. The app can only
/// send them, never read them back.
abstract interface class IngredientRequestRepository {
  /// The longest name. The database has the same limit.
  static const maxNameLength = 80;

  /// Sends [name], as the user typed it in the language of [languageCode].
  Future<Result<void>> send(String name, {required String languageCode});
}
