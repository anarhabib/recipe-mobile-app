import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/l10n/app_language.dart';
import 'package:nush/core/l10n/app_locale.dart';

void main() {
  test('the app language starts as Azerbaijani', () {
    final container = ProviderContainer.test();

    expect(container.read(appLocaleProvider).languageCode, 'az');
  });

  test('choose switches the app language', () {
    final container = ProviderContainer.test();

    container.read(appLocaleProvider.notifier).choose(AppLanguage.ru);

    expect(container.read(appLocaleProvider).languageCode, 'ru');
  });

  test('every app language has a locale with its own code', () {
    final codes = AppLanguage.values.map((language) => language.locale);

    expect(codes.map((locale) => locale.languageCode), ['az', 'ru', 'en']);
  });
}
