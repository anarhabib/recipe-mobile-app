import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'has_saved_recipes.g.dart';

/// Whether the phone already had recipes when the app started. Recipes that
/// are downloaded later don't change it, so the first start stays the first.
@Riverpod(keepAlive: true)
bool hasSavedRecipes(Ref ref) {
  return ref.read(localStoreProvider).read(StoreKey.recipeCatalog) != null;
}
