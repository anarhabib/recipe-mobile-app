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

  /// The language for a phone set to [phone], its languages in the user's
  /// order. The first one wins when the app speaks it. Otherwise Azerbaijani
  /// for a phone whose region is Azerbaijan, and English for any other.
  static AppLanguage forDevice(List<Locale> phone) {
    final own = values.asNameMap()[phone.firstOrNull?.languageCode];
    if (own != null) return own;

    final isInAzerbaijan = phone.any((locale) => locale.countryCode == 'AZ');

    return isInAzerbaijan ? az : en;
  }

  /// The language with this [code], such as `ru`. Azerbaijani when the code
  /// is missing or unknown.
  static AppLanguage fromCode(String? code) {
    return values.firstWhere((value) => value.name == code, orElse: () => az);
  }
}
