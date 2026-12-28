import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';

/// Which world kitchens stand in the sheet of sections. With many kitchens
/// only a few do, and the rest are in the list of all of them.
abstract final class KitchenShortlist {
  /// Two rows of four circles.
  static const places = 8;

  /// Whether some of [kitchens] have to go to the list.
  static bool isNeeded(List<Kitchen> kitchens) => kitchens.length > places;

  /// All of [kitchens] while they fit. Otherwise the ones with the most
  /// [recipes], leaving one place for the circle that opens the list. Equals
  /// keep their order, and the kitchen [openId] is always among them.
  static List<Kitchen> pick({
    required List<Kitchen> kitchens,
    required List<Recipe> recipes,
    required String? openId,
  }) {
    if (!isNeeded(kitchens)) return kitchens;

    final ranked = _ranked(kitchens, recipes);
    final shortlist = ranked.take(places - 1).toList();
    final isLeftOut = shortlist.every((kitchen) => kitchen.id != openId);
    final open = ranked.where((kitchen) => kitchen.id == openId).firstOrNull;

    if (isLeftOut && open != null) shortlist.last = open;

    return shortlist;
  }

  /// How many of [recipes] each kitchen has, by its id.
  static Map<String, int> counts(List<Recipe> recipes) {
    final counts = <String, int>{};
    for (final recipe in recipes) {
      counts.update(recipe.kitchenId, (count) => count + 1, ifAbsent: () => 1);
    }

    return counts;
  }

  // `List.sort` doesn't keep the order of equals, so their place breaks ties.
  static List<Kitchen> _ranked(List<Kitchen> kitchens, List<Recipe> recipes) {
    final found = counts(recipes);
    int countOf(int place) => found[kitchens[place].id] ?? 0;

    final places = List.generate(kitchens.length, (place) => place)
      ..sort((first, second) {
        final byCount = countOf(second).compareTo(countOf(first));

        return byCount != 0 ? byCount : first.compareTo(second);
      });

    return [for (final place in places) kitchens[place]];
  }
}
