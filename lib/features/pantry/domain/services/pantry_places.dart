import 'package:mise/features/pantry/domain/entities/pantry_item.dart';
import 'package:mise/features/pantry/domain/services/shelf_life.dart';

/// Where the app puts an ingredient before the user moves it.
abstract final class PantryPlaces {
  /// Kept cold, but without a storage time of their own.
  static const _coldIds = {
    'lamb-tail-fat',
    'lamb-liver',
    'chicken-frankfurters',
    'cooked-chicken-breast',
    'sea-bass',
    'carp',
    'sturgeon',
    'cod',
    'yogurt',
    'strained-yogurt',
    'mozzarella',
    'feta',
    'dill',
    'basil',
    'mint',
    'arugula',
    'cucumber',
    'mayonnaise',
  };

  static PantryPlace of(String ingredientId) {
    final isCold =
        _coldIds.contains(ingredientId) ||
        ShelfLife.fridgeDays.containsKey(ingredientId);

    return isCold ? PantryPlace.fridge : PantryPlace.shelf;
  }
}
