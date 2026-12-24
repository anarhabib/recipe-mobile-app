import 'package:nush/core/errors/result.dart';
import 'package:nush/core/photos/photo_size.dart';
import 'package:nush/features/onboarding/data/welcome_seen.dart';
import 'package:nush/features/onboarding/presentation/providers/welcome_recipes.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/presentation/providers/discover_controller.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_layout.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'opening_photos.g.dart';

/// A dish photo's file name and the size it is shown in.
typedef PhotoRequest = ({String file, PhotoSize size});

/// The kitchens in the sheet's first row.
const _kitchens = 4;

/// The photos the first screen shows: Welcome's four pages, or Discover's
/// top cards and sections. The opening stays until enough of them
/// are loaded.
///
/// Fails when the recipes themselves can't be loaded.
@riverpod
Future<Set<PhotoRequest>> openingPhotos(Ref ref) async {
  if (!ref.read(welcomeSeenProvider)) return await _welcomePhotos(ref);

  final discover = await ref.watch(discoverControllerProvider.future);
  // The section pictures are loaded too, so the sheet opens with them.
  final recipes = [
    ...discover.shown.take(SwipeLayout.shownCards),
    for (final category in MealCategory.values) ?discover.coverOf(category),
    for (final kitchen in discover.offeredKitchens.take(_kitchens))
      ?discover.kitchenCoverOf(kitchen.id),
  ];

  return {
    for (final recipe in recipes)
      if (recipe.image case final file?) (file: file, size: .card),
  };
}

Future<Set<PhotoRequest>> _welcomePhotos(Ref ref) async {
  final repository = ref.watch(recipeRepositoryProvider);
  final welcome = ref.watch(welcomeRecipesProvider.future);
  // A dish that is missing on Welcome is fine, but no recipes at all isn't.
  if (await repository.recipes() case Err(:final failure)) throw failure;

  return {
    for (final recipe in await welcome)
      if (recipe?.image case final file?) (file: file, size: .full),
  };
}
