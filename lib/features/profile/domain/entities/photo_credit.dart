import 'package:freezed_annotation/freezed_annotation.dart';

part 'photo_credit.freezed.dart';

/// Who took one dish photo, and the license that lets the app show it.
@freezed
abstract class PhotoCredit with _$PhotoCredit {
  const factory({
    /// The photo's path in the app, the same as its recipe's `image`.
    required String image,

    /// The photo's name on Wikimedia Commons.
    required String originalTitle,

    /// The photo's page on Wikimedia Commons.
    required Uri originalLink,
    required String author,

    /// The license's short name, such as `CC BY-SA 4.0`.
    required String license,
    required Uri licenseLink,
  }) = _PhotoCredit;
}
