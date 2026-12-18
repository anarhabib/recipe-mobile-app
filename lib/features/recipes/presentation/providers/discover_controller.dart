import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/presentation/providers/discover_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'discover_controller.g.dart';

/// Loads the kitchens and recipes for Discover and remembers which kitchen
/// is picked.
@riverpod
class DiscoverController extends _$DiscoverController {
  @override
  Future<DiscoverState> build() async {
    final repository = ref.watch(recipeRepositoryProvider);
    final kitchens = _valueOf(await repository.kitchens());
    final recipes = _valueOf(await repository.recipes());

    if (kitchens.isEmpty) {
      throw DataFailure(StateError('The data has no kitchens'));
    }

    return DiscoverState(
      kitchens: kitchens,
      recipes: recipes,
      selectedKitchenId: kitchens.first.id,
    );
  }

  /// Shows tonight's recipe from the kitchen with [kitchenId].
  void selectKitchen(String kitchenId) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(current.copyWith(selectedKitchenId: kitchenId));
  }

  // A failure becomes Riverpod's error state, which the screen shows.
  static T _valueOf<T>(Result<T> result) {
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }
}
