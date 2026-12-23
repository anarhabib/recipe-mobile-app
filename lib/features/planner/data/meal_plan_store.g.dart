// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_plan_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The meals planned for coming days, in the order they were planned. A
/// planned meal has the same shape as a diary line: a day, a meal of the
/// day and a dish; it just isn't eaten yet.
///
/// Every change is saved on the phone, and `MealPlanTable` takes it to the
/// account. It is the user's own data, so nothing here is deleted for space.

@ProviderFor(MealPlanStore)
final mealPlanStoreProvider = MealPlanStoreProvider._();

/// The meals planned for coming days, in the order they were planned. A
/// planned meal has the same shape as a diary line: a day, a meal of the
/// day and a dish; it just isn't eaten yet.
///
/// Every change is saved on the phone, and `MealPlanTable` takes it to the
/// account. It is the user's own data, so nothing here is deleted for space.
final class MealPlanStoreProvider
    extends $NotifierProvider<MealPlanStore, List<MealLog>> {
  /// The meals planned for coming days, in the order they were planned. A
  /// planned meal has the same shape as a diary line: a day, a meal of the
  /// day and a dish; it just isn't eaten yet.
  ///
  /// Every change is saved on the phone, and `MealPlanTable` takes it to the
  /// account. It is the user's own data, so nothing here is deleted for space.
  MealPlanStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mealPlanStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mealPlanStoreHash();

  @$internal
  @override
  MealPlanStore create() => MealPlanStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<MealLog> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<MealLog>>(value),
    );
  }
}

String _$mealPlanStoreHash() => r'acd97c07a390408a6701f9784a4a7559b57208d7';

/// The meals planned for coming days, in the order they were planned. A
/// planned meal has the same shape as a diary line: a day, a meal of the
/// day and a dish; it just isn't eaten yet.
///
/// Every change is saved on the phone, and `MealPlanTable` takes it to the
/// account. It is the user's own data, so nothing here is deleted for space.

abstract class _$MealPlanStore extends $Notifier<List<MealLog>> {
  List<MealLog> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<MealLog>, List<MealLog>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<MealLog>, List<MealLog>>,
              List<MealLog>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
