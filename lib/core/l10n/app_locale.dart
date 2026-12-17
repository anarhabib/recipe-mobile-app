import 'dart:ui';

import 'package:mise/core/l10n/app_language.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_locale.g.dart';

/// The language the app shows. It always starts as Azerbaijani, whatever
/// language the phone uses.
///
/// Phase 3 saves the choice in Hive, so it survives a restart.
@Riverpod(keepAlive: true)
class AppLocale extends _$AppLocale {
  @override
  Locale build() => const Locale('az');

  void choose(AppLanguage language) => state = language.locale;
}
