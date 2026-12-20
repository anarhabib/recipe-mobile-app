// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dish_credits.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every photo's credit, with the dish's name from its recipe.

@ProviderFor(dishCredits)
final dishCreditsProvider = DishCreditsProvider._();

/// Every photo's credit, with the dish's name from its recipe.

final class DishCreditsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DishCredit>>,
          List<DishCredit>,
          FutureOr<List<DishCredit>>
        >
    with $FutureModifier<List<DishCredit>>, $FutureProvider<List<DishCredit>> {
  /// Every photo's credit, with the dish's name from its recipe.
  DishCreditsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dishCreditsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dishCreditsHash();

  @$internal
  @override
  $FutureProviderElement<List<DishCredit>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<DishCredit>> create(Ref ref) {
    return dishCredits(ref);
  }
}

String _$dishCreditsHash() => r'ffbce2470d8ab0e8ef6918f7ff5916deea430cb4';
