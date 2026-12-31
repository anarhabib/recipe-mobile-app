import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';

part 'menu_choices.freezed.dart';

/// What the user chose for their week menus. "Only healthy dishes" isn't
/// here: it is one switch for the whole app.
@freezed
abstract class MenuChoices with _$MenuChoices {
  const factory({
    /// Null means every dish.
    Diet? diet,

    /// Whether a dinner is also the next day's lunch.
    @Default(true) bool cooksAhead,

    /// Whether no dish is chosen twice in one week. Leftovers of
    /// [cooksAhead] don't count.
    @Default(false) bool avoidsRepeats,

    /// Whether dishes made with what is at home come first.
    @Default(false) bool usesPantry,
  }) = _MenuChoices;
}
