import 'dart:async';
import 'dart:ui';

import 'package:nush/core/l10n/app_language.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_locale.g.dart';

/// The phone's languages, the one the user likes most first. `App` asks for
/// them again when they change.
@Riverpod(keepAlive: true)
List<Locale> deviceLocales(Ref ref) => PlatformDispatcher.instance.locales;

/// The language the app shows. It follows the phone until the user picks one
/// in Profile. After that, the saved choice is used.
@Riverpod(keepAlive: true)
class AppLocale extends _$AppLocale {
  @override
  Locale build() {
    final code = ref.watch(localStoreProvider).read(StoreKey.language);

    final saved = AppLanguage.values.asNameMap()[code];
    final language =
        saved ?? AppLanguage.forDevice(ref.watch(deviceLocalesProvider));

    return language.locale;
  }

  void choose(AppLanguage language) {
    state = language.locale;
    unawaited(
      ref.read(localStoreProvider).write(StoreKey.language, language.name),
    );
  }
}
