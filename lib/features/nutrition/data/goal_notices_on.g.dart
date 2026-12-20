// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_notices_on.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the phone tells about the calorie goal. Saved on the phone.

@ProviderFor(GoalNoticesOn)
final goalNoticesOnProvider = GoalNoticesOnProvider._();

/// Whether the phone tells about the calorie goal. Saved on the phone.
final class GoalNoticesOnProvider
    extends $NotifierProvider<GoalNoticesOn, bool> {
  /// Whether the phone tells about the calorie goal. Saved on the phone.
  GoalNoticesOnProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goalNoticesOnProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goalNoticesOnHash();

  @$internal
  @override
  GoalNoticesOn create() => GoalNoticesOn();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$goalNoticesOnHash() => r'2cea5efdf4a1c2498ed828f0be7db3d8419d2758';

/// Whether the phone tells about the calorie goal. Saved on the phone.

abstract class _$GoalNoticesOn extends $Notifier<bool> {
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
