import 'dart:async';
import 'dart:ui';

import 'package:mise/core/l10n/app_language.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_locale.g.dart';

/// The language the app shows. The first start is always in Azerbaijani,
/// whatever language the phone uses. After that, the saved choice is used.
@Riverpod(keepAlive: true)
class AppLocale extends _$AppLocale {
  @override
  Locale build() {
    final code = ref.watch(localStoreProvider).read(StoreKey.language);

    return AppLanguage.fromCode(code).locale;
  }

  void choose(AppLanguage language) {
    state = language.locale;
    unawaited(
      ref.read(localStoreProvider).write(StoreKey.language, language.name),
    );
  }
}
