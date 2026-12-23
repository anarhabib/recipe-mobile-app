import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/community/domain/services/friend_merge.dart';

import '../example_community.dart';

void main() {
  final post = leylasPorridge;

  test('what is shared now takes the place of what was saved', () {
    final changed = post.copyWith(handle: 'leyla2');

    expect(
      FriendMerge.merge(
        saved: [post],
        shared: [changed],
        countedIds: {post.recipeId},
      ),
      [changed],
    );
  });

  test('one that is no longer shared is forgotten', () {
    expect(
      FriendMerge.merge(saved: [post], shared: [], countedIds: {}),
      isEmpty,
    );
  });

  test('a logged one stays hidden, without its photo', () {
    final [kept] = FriendMerge.merge(
      saved: [post],
      shared: [],
      countedIds: {post.recipeId},
    );

    expect(kept.recipe.isHidden, isTrue);
    expect(kept.recipe.photo, isNull);
    expect(kept.recipe.lines, post.recipe.lines);
  });
}
