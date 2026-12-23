import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// The dish everybody is asked to cook this week. It changes on Monday and is
/// the same on every phone, so it needs no server.
abstract final class DishOfWeek {
  /// A prime far above the number of recipes, so that one week after another
  /// jumps around the list and every dish gets its turn.
  static const _step = 7919;

  /// Null when [recipes] has no dish with a photo.
  static Recipe? of(List<Recipe> recipes, DateTime today) {
    final dishes = recipes.where((recipe) => recipe.image != null).toList()
      ..sort((a, b) => a.id.compareTo(b.id));
    if (dishes.isEmpty) return null;

    return dishes[_weekOf(today) * _step % dishes.length];
  }

  /// Weeks since Monday, 29 December 1969. Counted in UTC, where no day is
  /// shorter than the others.
  static int _weekOf(DateTime today) {
    final day = DateTime.utc(today.year, today.month, today.day);

    return (day.difference(DateTime.utc(1969, 12, 29)).inDays) ~/ 7;
  }
}
