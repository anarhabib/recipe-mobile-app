import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pantry_ids.g.dart';

/// The ids of everything at home, also what is running low. Recipes, the
/// basket and the plan only need to know this.
@Riverpod(keepAlive: true)
Set<String> pantryIds(Ref ref) {
  return ref.watch(pantryStoreProvider).keys.toSet();
}
