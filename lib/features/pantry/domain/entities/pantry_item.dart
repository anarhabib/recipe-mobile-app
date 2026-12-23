import 'package:freezed_annotation/freezed_annotation.dart';

part 'pantry_item.freezed.dart';

/// Where an ingredient is kept at home.
enum PantryPlace { fridge, freezer, shelf }

/// One ingredient at home. There are no amounts: it is there, or it is there
/// and running low.
@freezed
abstract class PantryItem with _$PantryItem {
  const factory({
    required String id,
    @Default(false) bool isLow,

    /// When it came home. Null for what was saved before dates were kept.
    DateTime? addedAt,

    /// Null until the user moves it: then the app picks the place.
    PantryPlace? place,
  }) = _PantryItem;
}
