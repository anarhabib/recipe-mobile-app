import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/core/l10n/localized_text.dart';

part 'kitchen.freezed.dart';

/// A world cuisine, such as Azerbaijani or Italian.
@freezed
abstract class Kitchen with _$Kitchen {
  const factory({
    required String id,

    /// The cuisine, as in "Azerbaijani · 75 min".
    required LocalizedText name,

    /// The short label under a kitchen in the Discover selector.
    required LocalizedText shortName,
    String? image,
  }) = _Kitchen;
}
