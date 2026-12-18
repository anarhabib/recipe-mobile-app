import 'package:freezed_annotation/freezed_annotation.dart';

part 'own_item.freezed.dart';

/// Something the user typed into the basket, such as bread or napkins. No
/// recipe needs it, so it has no amount.
@freezed
abstract class OwnItem with _$OwnItem {
  const factory({
    /// As the user typed it. No two items have the same name.
    required String name,
    @Default(false) bool isBought,
  }) = _OwnItem;

  const new _();

  /// Whether [other] is the same thing, written in capitals or not.
  bool isNamed(String other) => name.toLowerCase() == other.toLowerCase();
}
