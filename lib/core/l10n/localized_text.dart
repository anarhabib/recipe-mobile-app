import 'package:freezed_annotation/freezed_annotation.dart';

part 'localized_text.freezed.dart';
part 'localized_text.g.dart';

/// One text a user reads, such as a recipe title, in all three languages.
///
/// Azerbaijani is required. Russian and English fall back to it when they
/// are missing, so a screen always has something to show.
@freezed
abstract class LocalizedText with _$LocalizedText {
  const factory({required String az, String? ru, String? en}) = _LocalizedText;

  const new _();

  /// Reads the JSON shape `{"az": "…", "ru": "…", "en": "…"}`.
  factory fromJson(Map<String, Object?> json) => _$LocalizedTextFromJson(json);

  /// The text in [languageCode] (`az`, `ru` or `en`), or Azerbaijani.
  String resolve(String languageCode) {
    final text = switch (languageCode) {
      'ru' => ru,
      'en' => en,
      _ => az,
    };
    if (text == null || text.trim().isEmpty) return az;

    return text;
  }
}
