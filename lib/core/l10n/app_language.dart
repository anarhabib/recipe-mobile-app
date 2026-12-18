import 'dart:ui';

/// The languages the app speaks, in the order the switch shows them.
///
/// The short code and the language's own name are not translated: Russian is
/// always "Русский", whichever language the app is in. That is why they live
/// here and not in the ARB files.
enum AppLanguage {
  az('AZ', 'Azərbaycanca'),
  ru('RU', 'Русский'),
  en('EN', 'English');

  new(this.shortLabel, this.nativeName);

  /// What the switch shows, such as `AZ`.
  final String shortLabel;

  /// What a screen reader says, such as `Azərbaycanca`.
  final String nativeName;

  Locale get locale => Locale(name);

  /// The language with this [code], such as `ru`. Azerbaijani when the code
  /// is missing or unknown.
  static AppLanguage fromCode(String? code) {
    return values.firstWhere((value) => value.name == code, orElse: () => az);
  }
}
