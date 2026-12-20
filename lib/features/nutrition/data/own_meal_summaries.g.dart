// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_meal_summaries.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every own meal with its numbers, hidden ones too, so the diary finds the
/// meals of past days. Throws the failure when the ingredients can't be
/// read.

@ProviderFor(ownMealSummaries)
final ownMealSummariesProvider = OwnMealSummariesProvider._();

/// Every own meal with its numbers, hidden ones too, so the diary finds the
/// meals of past days. Throws the failure when the ingredients can't be
/// read.

final class OwnMealSummariesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<OwnMealSummary>>,
          List<OwnMealSummary>,
          FutureOr<List<OwnMealSummary>>
        >
    with
        $FutureModifier<List<OwnMealSummary>>,
        $FutureProvider<List<OwnMealSummary>> {
  /// Every own meal with its numbers, hidden ones too, so the diary finds the
  /// meals of past days. Throws the failure when the ingredients can't be
  /// read.
  OwnMealSummariesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownMealSummariesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownMealSummariesHash();

  @$internal
  @override
  $FutureProviderElement<List<OwnMealSummary>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<OwnMealSummary>> create(Ref ref) {
    return ownMealSummaries(ref);
  }
}

String _$ownMealSummariesHash() => r'2265878db2fbf0afbbcf10d7cbc0cb7bef3bb357';
