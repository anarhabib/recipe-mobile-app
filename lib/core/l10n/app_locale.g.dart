// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_locale.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The phone's languages, the one the user likes most first. `App` asks for
/// them again when they change.

@ProviderFor(deviceLocales)
final deviceLocalesProvider = DeviceLocalesProvider._();

/// The phone's languages, the one the user likes most first. `App` asks for
/// them again when they change.

final class DeviceLocalesProvider
    extends $FunctionalProvider<List<Locale>, List<Locale>, List<Locale>>
    with $Provider<List<Locale>> {
  /// The phone's languages, the one the user likes most first. `App` asks for
  /// them again when they change.
  DeviceLocalesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceLocalesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceLocalesHash();

  @$internal
  @override
  $ProviderElement<List<Locale>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Locale> create(Ref ref) {
    return deviceLocales(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Locale> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Locale>>(value),
    );
  }
}

String _$deviceLocalesHash() => r'f107d8a8ee86e8592a70d7764cd33fc5c090e675';

/// The language the app shows. It follows the phone until the user picks one
/// in Profile. After that, the saved choice is used.

@ProviderFor(AppLocale)
final appLocaleProvider = AppLocaleProvider._();

/// The language the app shows. It follows the phone until the user picks one
/// in Profile. After that, the saved choice is used.
final class AppLocaleProvider extends $NotifierProvider<AppLocale, Locale> {
  /// The language the app shows. It follows the phone until the user picks one
  /// in Profile. After that, the saved choice is used.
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

String _$appLocaleHash() => r'cebc60b97ed322c5cdaba8b355833ee82ec1b15b';

/// The language the app shows. It follows the phone until the user picks one
/// in Profile. After that, the saved choice is used.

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
