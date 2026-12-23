import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/cooked/domain/entities/recipe_cooks.dart';

void main() {
  test('reads what the server answers', () {
    final cooks = RecipeCooks.fromJson(const {
      'count': 3,
      'posts': [
        {
          'id': 7,
          'user_id': 'leyla-id',
          'handle': 'leyla',
          'display_name': null,
          'author_photo': null,
          'photo': 'abc.jpg',
          'cooked_at': '2026-12-23T10:00:00+00:00',
          'is_mine': false,
        },
      ],
    });

    expect(cooks.count, 3);
    expect(cooks.hasUnseen, isTrue);
    expect(cooks.mine, isNull);
    expect(cooks.posts.single.image, 'cooked/leyla-id/abc.jpg');
    expect(cooks.posts.single.contentId, 'cooked:7');
  });
}
