// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_plan.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The plan of the user. Everyone is on the free one until accounts come:
/// task 4.4 reads it from the user's profile.

@ProviderFor(currentPlan)
final currentPlanProvider = CurrentPlanProvider._();

/// The plan of the user. Everyone is on the free one until accounts come:
/// task 4.4 reads it from the user's profile.

final class CurrentPlanProvider
    extends $FunctionalProvider<UserPlan, UserPlan, UserPlan>
    with $Provider<UserPlan> {
  /// The plan of the user. Everyone is on the free one until accounts come:
  /// task 4.4 reads it from the user's profile.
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

String _$currentPlanHash() => r'eda2ad6b364e681260740a2b3d28dafef1546d8b';
