// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_log_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the app gets logged meals. Phase 3 swaps this one line for a
/// repository that saves them on the phone.

@ProviderFor(mealLogRepository)
final mealLogRepositoryProvider = MealLogRepositoryProvider._();

/// Where the app gets logged meals. Phase 3 swaps this one line for a
/// repository that saves them on the phone.

final class MealLogRepositoryProvider
    extends
        $FunctionalProvider<
          MealLogRepository,
          MealLogRepository,
          MealLogRepository
        >
    with $Provider<MealLogRepository> {
  /// Where the app gets logged meals. Phase 3 swaps this one line for a
  /// repository that saves them on the phone.
  MealLogRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mealLogRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mealLogRepositoryHash();

  @$internal
  @override
  $ProviderElement<MealLogRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MealLogRepository create(Ref ref) {
    return mealLogRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MealLogRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MealLogRepository>(value),
    );
  }
}

String _$mealLogRepositoryHash() => r'12feb2444d4dedf30acf8a1bb282bcd32acbe92f';
