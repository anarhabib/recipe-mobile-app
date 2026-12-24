import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/l10n/app_language.dart';
import 'package:nush/core/l10n/app_locale.dart';

void main() {
  ProviderContainer startApp(List<Locale> phone) {
    return ProviderContainer.test(
      overrides: [deviceLocalesProvider.overrideWithValue(phone)],
    );
  }

  String codeFor(List<Locale> phone) {
    return startApp(phone).read(appLocaleProvider).languageCode;
  }

  test('the app follows the language of the phone', () {
    expect(codeFor(const [Locale('az', 'AZ')]), 'az');
    expect(codeFor(const [Locale('ru', 'AZ')]), 'ru');
    expect(codeFor(const [Locale('en', 'US')]), 'en');
  });

  test('only the first language of the phone is asked for', () {
    expect(codeFor(const [Locale('tr', 'TR'), Locale('ru', 'RU')]), 'en');
  });

  test('a language the app lacks gives Azerbaijani in Azerbaijan', () {
    expect(codeFor(const [Locale('tr', 'AZ')]), 'az');
    expect(codeFor(const [Locale('de', 'DE'), Locale('en', 'AZ')]), 'az');
  });

  test('a language the app lacks gives English elsewhere', () {
    expect(codeFor(const [Locale('de', 'DE')]), 'en');
    expect(codeFor(const []), 'en');
  });

  test('choose wins over the language of the phone', () {
    final container = startApp(const [Locale('en', 'US')]);

    container.read(appLocaleProvider.notifier).choose(AppLanguage.ru);

    expect(container.read(appLocaleProvider).languageCode, 'ru');
  });

  test('every app language has a locale with its own code', () {
    final codes = AppLanguage.values.map((language) => language.locale);

    expect(codes.map((locale) => locale.languageCode), ['az', 'ru', 'en']);
  });
}
