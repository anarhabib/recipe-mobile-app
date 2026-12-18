// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'welcome_seen.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the user has finished Welcome once. Saved on the phone, so the
/// router can skip Welcome on the next start.

@ProviderFor(WelcomeSeen)
final welcomeSeenProvider = WelcomeSeenProvider._();

/// Whether the user has finished Welcome once. Saved on the phone, so the
/// router can skip Welcome on the next start.
final class WelcomeSeenProvider extends $NotifierProvider<WelcomeSeen, bool> {
  /// Whether the user has finished Welcome once. Saved on the phone, so the
  /// router can skip Welcome on the next start.
  WelcomeSeenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'welcomeSeenProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$welcomeSeenHash();

  @$internal
  @override
  WelcomeSeen create() => WelcomeSeen();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$welcomeSeenHash() => r'f3a5e89f7991982e5d50506d3de410de93a2528b';

/// Whether the user has finished Welcome once. Saved on the phone, so the
/// router can skip Welcome on the next start.

abstract class _$WelcomeSeen extends $Notifier<bool> {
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
