// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'week_menu_offer.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Some dishes to show on the Diary's week menu card, each from another
/// kitchen. Empty when the menu isn't offered: the user may not use it, or
/// every meal of the coming week is planned.
///
/// Someone without Plus doesn't see it either, until there is a paywall to
/// lead them to.

@ProviderFor(weekMenuOffer)
final weekMenuOfferProvider = WeekMenuOfferProvider._();

/// Some dishes to show on the Diary's week menu card, each from another
/// kitchen. Empty when the menu isn't offered: the user may not use it, or
/// every meal of the coming week is planned.
///
/// Someone without Plus doesn't see it either, until there is a paywall to
/// lead them to.

final class WeekMenuOfferProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Recipe>>,
          List<Recipe>,
          FutureOr<List<Recipe>>
        >
    with $FutureModifier<List<Recipe>>, $FutureProvider<List<Recipe>> {
  /// Some dishes to show on the Diary's week menu card, each from another
  /// kitchen. Empty when the menu isn't offered: the user may not use it, or
  /// every meal of the coming week is planned.
  ///
  /// Someone without Plus doesn't see it either, until there is a paywall to
  /// lead them to.
  WeekMenuOfferProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weekMenuOfferProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weekMenuOfferHash();

  @$internal
  @override
  $FutureProviderElement<List<Recipe>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Recipe>> create(Ref ref) {
    return weekMenuOffer(ref);
  }
}

String _$weekMenuOfferHash() => r'c088b24a3333df8a4dfcf37bfce3c664a6ea55c9';

/// Whether a breakfast, lunch or dinner of the coming week isn't planned.

@ProviderFor(_hasFreeMeals)
final _hasFreeMealsProvider = _HasFreeMealsProvider._();

/// Whether a breakfast, lunch or dinner of the coming week isn't planned.

final class _HasFreeMealsProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether a breakfast, lunch or dinner of the coming week isn't planned.
  _HasFreeMealsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'_hasFreeMealsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_hasFreeMealsHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return _hasFreeMeals(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$_hasFreeMealsHash() => r'5547ca3cf97905e87b3e10b0a7c54819320d7434';
