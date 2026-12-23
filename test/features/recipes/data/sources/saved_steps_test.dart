import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/recipes/data/sources/saved_steps.dart';

import '../seed_fixture.dart';

void main() {
  test('only the newest recipes stay', () async {
    final saved = SavedSteps(MemoryLocalStore());
    for (var index = 0; index < SavedSteps.mostRecipes; index++) {
      await saved.write('dish-$index', [stepJson()], version: 1);
    }
    // Saved again, so it is no longer the oldest.
    await saved.write('dish-0', [stepJson()], version: 2);
    await saved.write('one-more', [stepJson()], version: 2);

    expect(saved.read('dish-0')?.version, 2);
    expect(saved.read('dish-1'), isNull);
    expect(saved.read('dish-2')?.steps, hasLength(1));
  });

  test('unreadable steps count as not saved', () async {
    final store = MemoryLocalStore();
    final saved = SavedSteps(store);

    for (final text in ['{oops', '[]', '{"dish":{"steps":"none"}}']) {
      await store.write(StoreKey.recipeSteps, text);
      expect(saved.read('dish'), isNull);
    }
  });
}
