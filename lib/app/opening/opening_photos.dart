import 'package:mise/core/errors/result.dart';
import 'package:mise/core/photos/photo_size.dart';
import 'package:mise/features/onboarding/data/welcome_seen.dart';
import 'package:mise/features/onboarding/presentation/providers/welcome_recipes.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/meal_category.dart';
import 'package:mise/features/recipes/presentation/providers/discover_controller.dart';
import 'package:mise/features/recipes/presentation/widgets/swipe_layout.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'opening_photos.g.dart';

/// A dish photo's file name and the size it is shown in.
typedef PhotoRequest = ({String file, PhotoSize size});

/// The photos the first screen shows: Welcome's three pages, or Discover's
/// top cards and category chips. The opening stays until enough of them
/// are loaded.
///
/// Fails when the recipes themselves can't be loaded.
@riverpod
Future<Set<PhotoRequest>> openingPhotos(Ref ref) async {
  if (!ref.read(welcomeSeenProvider)) return await _welcomePhotos(ref);

  final discover = await ref.watch(discoverControllerProvider.future);
  final recipes = [
    ...discover.shown.take(SwipeLayout.shownCards),
    for (final category in MealCategory.values) ?discover.coverOf(category),
    ...discover.collage,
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
