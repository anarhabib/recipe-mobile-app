// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_meals.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The meals the user put together, the newest first, hidden ones too.
/// Saved on the phone and in the account. They are the user's own data, so
/// nothing here is ever deleted for space.

@ProviderFor(OwnMeals)
final ownMealsProvider = OwnMealsProvider._();

/// The meals the user put together, the newest first, hidden ones too.
/// Saved on the phone and in the account. They are the user's own data, so
/// nothing here is ever deleted for space.
final class OwnMealsProvider
    extends $NotifierProvider<OwnMeals, List<OwnMeal>> {
  /// The meals the user put together, the newest first, hidden ones too.
  /// Saved on the phone and in the account. They are the user's own data, so
  /// nothing here is ever deleted for space.
  OwnMealsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownMealsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownMealsHash();

  @$internal
  @override
  OwnMeals create() => OwnMeals();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<OwnMeal> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<OwnMeal>>(value),
    );
  }
}

String _$ownMealsHash() => r'186e34305023b0782183e2e6c4521d9421a8c18e';

/// The meals the user put together, the newest first, hidden ones too.
/// Saved on the phone and in the account. They are the user's own data, so
/// nothing here is ever deleted for space.

abstract class _$OwnMeals extends $Notifier<List<OwnMeal>> {
  List<OwnMeal> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<OwnMeal>, List<OwnMeal>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<OwnMeal>, List<OwnMeal>>,
              List<OwnMeal>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
