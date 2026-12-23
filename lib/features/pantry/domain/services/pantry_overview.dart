import 'package:mise/features/pantry/domain/entities/pantry_item.dart';
import 'package:mise/features/pantry/domain/services/pantry_places.dart';
import 'package:mise/features/pantry/domain/services/shelf_life.dart';

/// What My pantry shows about the items at home.
abstract final class PantryOverview {
  static PantryPlace placeOf(PantryItem item) {
    return item.place ?? PantryPlaces.of(item.id);
  }

  /// Whole days since [item] came home, or null when it isn't known.
  static int? daysAtHome(PantryItem item, DateTime now) {
    final added = item.addedAt?.toLocal();
    if (added == null) return null;

    final from = DateTime.utc(added.year, added.month, added.day);
    final to = DateTime.utc(now.year, now.month, now.day);

    return to.difference(from).inDays;
  }

  /// Whether a food in the fridge is as old as its shortest storage time.
  static bool isDueSoon(PantryItem item, DateTime now) {
    final limit = ShelfLife.fridgeDays[item.id];
    final days = daysAtHome(item, now);
    if (limit == null || days == null) return false;

    return placeOf(item) == PantryPlace.fridge && days >= limit;
  }
}
