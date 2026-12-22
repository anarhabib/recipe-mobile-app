// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_log_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every meal in the diary. Recipe detail, How to make and own meals add to
/// it, and the Diary shows it.
///
/// It is in `data/`, not `presentation/`, so other features may use it.
/// Every change is saved on the phone.

@ProviderFor(MealLogStore)
final mealLogStoreProvider = MealLogStoreProvider._();

/// Every meal in the diary. Recipe detail, How to make and own meals add to
/// it, and the Diary shows it.
///
/// It is in `data/`, not `presentation/`, so other features may use it.
/// Every change is saved on the phone.
final class MealLogStoreProvider
    extends $AsyncNotifierProvider<MealLogStore, List<MealLog>> {
  /// Every meal in the diary. Recipe detail, How to make and own meals add to
  /// it, and the Diary shows it.
  ///
  /// It is in `data/`, not `presentation/`, so other features may use it.
  /// Every change is saved on the phone.
  MealLogStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mealLogStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mealLogStoreHash();

  @$internal
  @override
  MealLogStore create() => MealLogStore();
}

String _$mealLogStoreHash() => r'69a99b44e32e52fa6b727e87417675ad76e5d96d';

/// Every meal in the diary. Recipe detail, How to make and own meals add to
/// it, and the Diary shows it.
///
/// It is in `data/`, not `presentation/`, so other features may use it.
/// Every change is saved on the phone.

abstract class _$MealLogStore extends $AsyncNotifier<List<MealLog>> {
  FutureOr<List<MealLog>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<MealLog>>, List<MealLog>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<MealLog>>, List<MealLog>>,
              AsyncValue<List<MealLog>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
