// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_jokes_on.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the app jokes about a meal that isn't healthy. On until the user
/// turns it off. Saved on the phone.
///
/// It never asks for permission: the phone jokes only when `GoalNoticesOn`
/// is on too.

@ProviderFor(FoodJokesOn)
final foodJokesOnProvider = FoodJokesOnProvider._();

/// Whether the app jokes about a meal that isn't healthy. On until the user
/// turns it off. Saved on the phone.
///
/// It never asks for permission: the phone jokes only when `GoalNoticesOn`
/// is on too.
final class FoodJokesOnProvider extends $NotifierProvider<FoodJokesOn, bool> {
  /// Whether the app jokes about a meal that isn't healthy. On until the user
  /// turns it off. Saved on the phone.
  ///
  /// It never asks for permission: the phone jokes only when `GoalNoticesOn`
  /// is on too.
  FoodJokesOnProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foodJokesOnProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foodJokesOnHash();

  @$internal
  @override
  FoodJokesOn create() => FoodJokesOn();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$foodJokesOnHash() => r'fd6fa3310eb9827f303a3dc7f3f481b5432304ba';

/// Whether the app jokes about a meal that isn't healthy. On until the user
/// turns it off. Saved on the phone.
///
/// It never asks for permission: the phone jokes only when `GoalNoticesOn`
/// is on too.

abstract class _$FoodJokesOn extends $Notifier<bool> {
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
