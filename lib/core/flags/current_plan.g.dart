// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_plan.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The plan in the user's profile. Free without an account.

@ProviderFor(currentPlan)
final currentPlanProvider = CurrentPlanProvider._();

/// The plan in the user's profile. Free without an account.

final class CurrentPlanProvider
    extends $FunctionalProvider<UserPlan, UserPlan, UserPlan>
    with $Provider<UserPlan> {
  /// The plan in the user's profile. Free without an account.
  CurrentPlanProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentPlanProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentPlanHash();

  @$internal
  @override
  $ProviderElement<UserPlan> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UserPlan create(Ref ref) {
    return currentPlan(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserPlan value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserPlan>(value),
    );
  }
}

String _$currentPlanHash() => r'c3a74fbd4d5cf34997fdcef297092fd9b2389629';
