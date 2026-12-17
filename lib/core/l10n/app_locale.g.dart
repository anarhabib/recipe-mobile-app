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
/// Task 2.9 turns this into a notifier with a setter for the language switch.

@ProviderFor(appLocale)
final appLocaleProvider = AppLocaleProvider._();

/// The language the app shows. It always starts as Azerbaijani, whatever
/// language the phone uses.
///
/// Task 2.9 turns this into a notifier with a setter for the language switch.

final class AppLocaleProvider
    extends $FunctionalProvider<Locale, Locale, Locale>
    with $Provider<Locale> {
  /// The language the app shows. It always starts as Azerbaijani, whatever
  /// language the phone uses.
  ///
  /// Task 2.9 turns this into a notifier with a setter for the language switch.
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
  $ProviderElement<Locale> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Locale create(Ref ref) {
    return appLocale(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Locale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Locale>(value),
    );
  }
}

String _$appLocaleHash() => r'dd4221ecc2d85ac9778046ad4acf7d352629dd1b';
