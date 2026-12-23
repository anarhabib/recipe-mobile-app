import 'package:nush/core/errors/result.dart';
import 'package:nush/features/basket/domain/entities/basket_entry.dart';
import 'package:nush/features/basket/domain/repositories/basket_repository.dart';

/// A basket with 10 things to buy for two real seed recipes.
class ExampleBasket implements BasketRepository {
  const new();

  @override
  Future<Result<void>> save(List<BasketEntry> entries) async => const Ok(null);

  @override
  Future<Result<List<BasketEntry>>> entries() async => const Ok([
    BasketEntry(
      recipeId: 'shah-plov',
      servings: 6,
      ingredientIds: [
        'basmati-rice',
        'lamb-shoulder',
        'dried-apricots',
        'chestnuts',
        'golden-raisins',
        'thin-lavash',
      ],
    ),
    BasketEntry(
      recipeId: 'red-lentil-soup',
      servings: 2,
      ingredientIds: ['red-lentils', 'onion', 'carrot', 'tomato-paste'],
    ),
  ]);
}
