import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logging/logging.dart';
import 'package:nush/core/photos/own_photo_files.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/features/own_recipes/data/dtos/own_recipe_dto.dart';
import 'package:nush/features/own_recipes/data/own_photo_sync.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/recipes/data/favorite_recipes.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'own_recipes.g.dart';

/// The recipes the user wrote, the newest first, with drafts and deleted
/// ones. Saved on the phone and in the account. They are the user's own
/// data, so nothing here is ever deleted for space.
@Riverpod(keepAlive: true)
class OwnRecipes extends _$OwnRecipes {
  static final _log = Logger('OwnRecipes');
  static final Random _random = Random();

  /// Ids and file names stay short: their columns are limited.
  static const _radix = 36;
  static const int _noise = 1 << 30;

  @override
  List<OwnRecipe> build() {
    final saved = ref.watch(localStoreProvider).read(StoreKey.ownRecipes);
    if (saved == null) return const [];

    try {
      return _decode(saved);
    } on FormatException catch (error) {
      _log.warning('Could not read the own recipes', error);
    } on CheckedFromJsonException catch (error) {
      _log.warning('Could not read the own recipes', error);
    }

    return const [];
  }

  /// The recipe with [id], or null.
  OwnRecipe? byId(String? id) {
    for (final recipe in state) {
      if (recipe.id == id) return recipe;
    }

    return null;
  }

  /// An empty recipe that isn't saved yet.
  OwnRecipe start({required String kitchenId}) {
    return OwnRecipe(
      id: '${_timeCode()}${_random.nextInt(_noise).toRadixString(_radix)}',
      name: '',
      kitchenId: kitchenId,
    );
  }

  /// Saves [recipe]: a new one goes first, a changed one stays in its
  /// place. A [newPhoto] takes the place of the one before.
  Future<void> save(OwnRecipe recipe, {Uint8List? newPhoto}) async {
    var saved = recipe;
    if (newPhoto != null) {
      // A new name each time, so the old photo is never shown from memory.
      final file = '${recipe.id}-${_timeCode()}.jpg';
      await ref.read(ownPhotoFilesProvider).save(file, newPhoto);
      if (!ref.mounted) return;

      saved = recipe.copyWith(photo: file);
    }

    final before = byId(recipe.id);
    _save([
      if (before == null) saved,
      for (final old in state)
        if (old.id == saved.id) saved else old,
    ]);
    if (before?.photo != saved.photo) _dropPhoto(before?.photo);
  }

  /// Deletes the recipe with [id]. One that could be cooked is only hidden,
  /// without its photo, so the days it was eaten keep their numbers.
  void delete(String id) {
    final recipe = byId(id);
    if (recipe == null) return;

    final hidden = recipe.copyWith(isHidden: true, photo: null);
    _save([
      for (final old in state)
        if (old.id != id) old else if (recipe.isComplete) hidden,
    ]);
    _dropPhoto(recipe.photo);

    final favorites = ref.read(favoriteRecipesProvider);
    if (favorites.contains(recipe.recipeId)) {
      ref.read(favoriteRecipesProvider.notifier).toggle(recipe.recipeId);
    }
  }

  /// Makes the family's recipes private again, once the user has left it.
  void takeFromFamily() {
    if (!state.any((recipe) => recipe.audience == .family)) return;

    _save([
      for (final recipe in state)
        if (recipe.audience == .family)
          recipe.copyWith(audience: .onlyMe)
        else
          recipe,
    ]);
  }

  /// Takes over the list from the account.
  void replaceAll(List<OwnRecipe> recipes) => _save(recipes);

  void _dropPhoto(String? file) {
    if (file != null) unawaited(ref.read(ownPhotoSyncProvider).drop(file));
  }

  String _timeCode() {
    return ref
        .read(clockProvider)()
        .microsecondsSinceEpoch
        .toRadixString(_radix);
  }

  void _save(List<OwnRecipe> recipes) {
    state = recipes;
    final dtos = [
      for (final recipe in recipes) OwnRecipeDto.fromEntity(recipe),
    ];

    unawaited(
      ref.read(localStoreProvider).write(StoreKey.ownRecipes, jsonEncode(dtos)),
    );
  }

  static List<OwnRecipe> _decode(String text) {
    final json = jsonDecode(text);
    if (json is! List<Object?>) {
      throw FormatException('The own recipes are not a list', text);
    }

    return [
      for (final item in json.whereType<Map<String, Object?>>())
        OwnRecipeDto.fromJson(item).toEntity(),
    ];
  }
}
