// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_version.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The version of this app. `main.dart` replaces it with the real one that
/// `bootstrap` read, so only tests get the unknown one.

@ProviderFor(appVersion)
final appVersionProvider = AppVersionProvider._();

/// The version of this app. `main.dart` replaces it with the real one that
/// `bootstrap` read, so only tests get the unknown one.

final class AppVersionProvider
    extends $FunctionalProvider<AppVersion, AppVersion, AppVersion>
    with $Provider<AppVersion> {
  /// The version of this app. `main.dart` replaces it with the real one that
  /// `bootstrap` read, so only tests get the unknown one.
  AppVersionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appVersionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appVersionHash();

  @$internal
  @override
  $ProviderElement<AppVersion> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppVersion create(Ref ref) {
    return appVersion(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppVersion value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppVersion>(value),
    );
  }
}

String _$appVersionHash() => r'44fd2d7ca589daa3ad07e4102e24470ef7401c32';
