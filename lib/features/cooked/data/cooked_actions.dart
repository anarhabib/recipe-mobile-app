import 'dart:typed_data';

import 'package:mise/core/errors/result.dart';
import 'package:mise/features/community/data/hidden_content.dart';
import 'package:mise/features/cooked/data/recipe_cooks_source.dart';
import 'package:mise/features/cooked/data/repositories/cooked_repository_provider.dart';
import 'package:mise/features/cooked/domain/entities/cooked_post.dart';
import 'package:mise/features/own_recipes/data/food_check.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cooked_actions.g.dart';

/// How sharing a photo ended.
enum CookedShareEnd { done, noFood, failed }

/// What the user does with their photos of cooked dishes. After each change
/// that worked, the recipe's photos are asked for again.
class CookedActions {
  const new(this._ref);

  final Ref _ref;

  /// Others will see [jpeg], so the phone first looks for food in it.
  Future<CookedShareEnd> share(String recipeId, Uint8List jpeg) async {
    if (!await _ref.read(foodCheckProvider).showsFood(jpeg)) return .noFood;

    final result = await _ref
        .read(cookedRepositoryProvider)
        .share(recipeId, jpeg);
    if (result is! Ok) return .failed;

    _refresh();

    return .done;
  }

  /// Gives true when the server agreed.
  Future<bool> remove(CookedPost post) async {
    final result = await _ref.read(cookedRepositoryProvider).remove(post.id);
    if (result is! Ok) return false;

    _refresh();

    return true;
  }

  void _refresh() {
    _ref
      ..invalidate(recipeCooksProvider)
      ..invalidate(hiddenContentProvider);
  }
}

@Riverpod(keepAlive: true)
CookedActions cookedActions(Ref ref) => CookedActions(ref);
