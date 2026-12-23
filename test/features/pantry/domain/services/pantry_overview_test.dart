import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/pantry/domain/entities/pantry_item.dart';
import 'package:mise/features/pantry/domain/services/pantry_overview.dart';

void main() {
  final now = DateTime(2026, 12, 23, 9);

  PantryItem item(String id, int daysAgo, [PantryPlace? place]) {
    return PantryItem(
      id: id,
      place: place,
      addedAt: DateTime(2026, 12, 23 - daysAgo, 22).toUtc(),
    );
  }

  test('days are counted by the calendar, not by 24 hours', () {
    expect(PantryOverview.daysAtHome(item('eggs', 1), now), 1);
    expect(PantryOverview.daysAtHome(const PantryItem(id: 'eggs'), now), null);
  });

  test('only cold food with a known storage time is due', () {
    expect(PantryOverview.isDueSoon(item('spinach', 7), now), isTrue);
    expect(PantryOverview.isDueSoon(item('spinach', 6), now), isFalse);
    expect(PantryOverview.isDueSoon(item('flour', 400 ~/ 20), now), isFalse);
    expect(
      PantryOverview.isDueSoon(
        item('minced-beef', 9, PantryPlace.freezer),
        now,
      ),
      isFalse,
    );
  });
}
