// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_ai_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Who asks the AI. Tests replace it, because they have no internet.

@ProviderFor(foodAiRepository)
final foodAiRepositoryProvider = FoodAiRepositoryProvider._();

/// Who asks the AI. Tests replace it, because they have no internet.

final class FoodAiRepositoryProvider
    extends
        $FunctionalProvider<
          FoodAiRepository,
          FoodAiRepository,
          FoodAiRepository
        >
    with $Provider<FoodAiRepository> {
  /// Who asks the AI. Tests replace it, because they have no internet.
  FoodAiRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foodAiRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foodAiRepositoryHash();

  @$internal
  @override
  $ProviderElement<FoodAiRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FoodAiRepository create(Ref ref) {
    return foodAiRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FoodAiRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FoodAiRepository>(value),
    );
  }
}

String _$foodAiRepositoryHash() => r'e3b432e01849113bcae6e1448dea9f8af2df3743';
