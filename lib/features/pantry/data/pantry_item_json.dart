import 'package:nush/features/pantry/domain/entities/pantry_item.dart';

/// A [PantryItem] as saved on the phone and in the account.
abstract final class PantryItemJson {
  /// Also reads a bare id, as the pantry was saved before.
  static PantryItem? read(Object? json) {
    if (json is String) return PantryItem(id: json);
    if (json case {'ingredient_id': final String id}) {
      return PantryItem(
        id: id,
        isLow: json['is_low'] == true,
        addedAt: switch (json['added_at']) {
          final String text => DateTime.tryParse(text)?.toUtc(),
          _ => null,
        },
        place: PantryPlace.values.asNameMap()[json['place']],
      );
    }

    return null;
  }

  /// Always the same keys in the same order: sync compares the texts.
  static Map<String, Object?> write(PantryItem item) {
    return {
      'ingredient_id': item.id,
      'is_low': item.isLow,
      'added_at': item.addedAt?.toUtc().toIso8601String(),
      'place': item.place?.name,
    };
  }
}
