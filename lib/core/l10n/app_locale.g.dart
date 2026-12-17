// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_locale.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The language the app shows. It always starts as Azerbaijani, whatever
/// language the phone uses.
///
/// Phase 3 saves the choice in Hive, so it survives a restart.

@ProviderFor(AppLocale)
final appLocaleProvider = AppLocaleProvider._();

/// The language the app shows. It always starts as Azerbaijani, whatever
/// language the phone uses.
///
/// Phase 3 saves the choice in Hive, so it survives a restart.
final class AppLocaleProvider extends $NotifierProvider<AppLocale, Locale> {
  /// The language the app shows. It always starts as Azerbaijani, whatever
  /// language the phone uses.
  ///
  /// Phase 3 saves the choice in Hive, so it survives a restart.
  AppLocaleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLocaleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appLocaleHash();

  @$internal
  @override
  AppLocale create() => AppLocale();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Locale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Locale>(value),
    );
  }
}

String _$appLocaleHash() => r'66b78a96ff272e5b7113c5360c504220d13794c2';

/// The language the app shows. It always starts as Azerbaijani, whatever
/// language the phone uses.
///
/// Phase 3 saves the choice in Hive, so it survives a restart.

abstract class _$AppLocale extends $Notifier<Locale> {
  Locale build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Locale, Locale>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Locale, Locale>,
              Locale,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
