import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/community/domain/entities/profile_badge.dart';

void main() {
  test('nothing is earned with nothing done or known', () {
    expect(ProfileBadge.earned(recipes: 0), isEmpty);
  });

  test('the first dish and the first recipe each earn a badge', () {
    expect(ProfileBadge.earned(recipes: 1, cooks: 1, cookedByOthers: 9), [
      ProfileBadge.firstCook,
      ProfileBadge.firstRecipe,
    ]);
  });

  test('ten dishes and ten cooks by others earn the rest', () {
    expect(
      ProfileBadge.earned(recipes: 2, cooks: 10, cookedByOthers: 10),
      ProfileBadge.values,
    );
  });
}
