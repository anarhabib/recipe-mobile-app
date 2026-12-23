import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/features/profile/domain/entities/photo_credit.dart';

part 'dish_credit.freezed.dart';

/// A photo's credit with the name of the dish on it.
@freezed
abstract class DishCredit with _$DishCredit {
  const factory({
    required PhotoCredit credit,

    /// The photo to show, with its version when a recipe uses it.
    required String image,

    /// Null when no recipe uses the photo, or the recipes can't be read. The
    /// credit is shown anyway, because the license asks for it.
    LocalizedText? dishName,
  }) = _DishCredit;

  const new _();

  /// What to call the photo: the dish, or else the photo's own title.
  String nameIn(String languageCode) {
    return dishName?.resolve(languageCode) ?? credit.originalTitle;
  }
}
