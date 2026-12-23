import 'dart:typed_data';

import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/cooked/domain/entities/cooked_post.dart';
import 'package:nush/features/cooked/domain/entities/recipe_cooks.dart';
import 'package:nush/features/cooked/domain/repositories/cooked_repository.dart';

/// A server with the photos of cooked dishes. Sharing adds Anna's own.
class FakeCookedRepository implements CookedRepository {
  new({this.cooks = const {}, this.total = 0, this.cookedCount = 0});

  /// By the recipe's id.
  Map<String, RecipeCooks> cooks;
  int total;
  int cookedCount;

  /// What was shared: the recipe and the photo.
  final List<(String, Uint8List)> shared = [];

  /// When it is set, every request fails with it.
  Failure? failure;

  Result<T> _answer<T>(T Function() value) {
    final failure = this.failure;

    return failure == null ? Ok(value()) : Err(failure);
  }

  @override
  Future<Result<RecipeCooks>> cooksOf(String recipeId) async {
    return _answer(() => cooks[recipeId] ?? const RecipeCooks());
  }

  @override
  Future<Result<void>> share(String recipeId, Uint8List jpeg) async {
    return _answer(() {
      shared.add((recipeId, jpeg));
      final before = cooks[recipeId] ?? const RecipeCooks();
      final mine = CookedPost(
        id: 100,
        userId: 'anna-id',
        handle: 'anna',
        photo: 'mine.jpg',
        cookedAt: DateTime.utc(2026, 12, 23, 12),
        isMine: true,
      );
      cooks = {
        ...cooks,
        recipeId: RecipeCooks(
          count: before.count + (before.mine == null ? 1 : 0),
          posts: [mine, ...before.posts.where((post) => !post.isMine)],
        ),
      };
    });
  }

  @override
  Future<Result<void>> remove(int postId) async {
    return _answer(() {
      cooks = {
        for (final MapEntry(:key, :value) in cooks.entries)
          key: RecipeCooks(
            count:
                value.count -
                (value.posts.any((it) => it.id == postId) ? 1 : 0),
            posts: [...value.posts.where((post) => post.id != postId)],
          ),
      };
    });
  }

  @override
  Future<Result<int>> totalOf(String userId) async => _answer(() => total);

  @override
  Future<Result<int>> countBy(String userId) async {
    return _answer(() => cookedCount);
  }
}
