import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/basket/domain/entities/own_amount.dart';

part 'own_item.freezed.dart';

/// Something the user typed into the basket, such as bread or napkins. No
/// recipe needs it, so it has an amount only when the user typed one.
@freezed
abstract class OwnItem with _$OwnItem {
  const factory({
    /// What the user typed, without the amount. No two items have the same
    /// name.
    required String name,
    OwnAmount? amount,
    @Default(false) bool isBought,
  }) = _OwnItem;

  const new _();

  /// Whether [other] is the same thing, written in capitals or not.
  bool isNamed(String other) => name.toLowerCase() == other.toLowerCase();
}
