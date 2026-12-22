// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_feedback_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where feedback about recipes goes. Tests replace it, because they have no
/// internet.

@ProviderFor(recipeFeedbackRepository)
final recipeFeedbackRepositoryProvider = RecipeFeedbackRepositoryProvider._();

/// Where feedback about recipes goes. Tests replace it, because they have no
/// internet.

final class RecipeFeedbackRepositoryProvider
    extends
        $FunctionalProvider<
          RecipeFeedbackRepository,
          RecipeFeedbackRepository,
          RecipeFeedbackRepository
        >
    with $Provider<RecipeFeedbackRepository> {
  /// Where feedback about recipes goes. Tests replace it, because they have no
  /// internet.
  RecipeFeedbackRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recipeFeedbackRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recipeFeedbackRepositoryHash();

  @$internal
  @override
  $ProviderElement<RecipeFeedbackRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RecipeFeedbackRepository create(Ref ref) {
    return recipeFeedbackRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecipeFeedbackRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecipeFeedbackRepository>(value),
    );
  }
}

String _$recipeFeedbackRepositoryHash() =>
    r'8427c5f85c6398b5615c83cecf5cab2d0ca9bc68';
