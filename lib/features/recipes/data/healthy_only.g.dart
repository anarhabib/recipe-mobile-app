// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'healthy_only.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether Discover and search offer only healthy dishes (`HealthyCheck`).
/// Off until the user turns it on. Saved on the phone.

@ProviderFor(HealthyOnly)
final healthyOnlyProvider = HealthyOnlyProvider._();

/// Whether Discover and search offer only healthy dishes (`HealthyCheck`).
/// Off until the user turns it on. Saved on the phone.
final class HealthyOnlyProvider extends $NotifierProvider<HealthyOnly, bool> {
  /// Whether Discover and search offer only healthy dishes (`HealthyCheck`).
  /// Off until the user turns it on. Saved on the phone.
  HealthyOnlyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'healthyOnlyProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$healthyOnlyHash();

  @$internal
  @override
  HealthyOnly create() => HealthyOnly();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$healthyOnlyHash() => r'57fe6fa85708582c472a5ecaccf1d458f9d462a7';

/// Whether Discover and search offer only healthy dishes (`HealthyCheck`).
/// Off until the user turns it on. Saved on the phone.

abstract class _$HealthyOnly extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
