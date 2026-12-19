// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_search_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What is typed and picked in search. It is forgotten when search closes.
///
/// Picking a filter's chosen value again removes it.

@ProviderFor(RecipeSearchController)
final recipeSearchControllerProvider = RecipeSearchControllerProvider._();

/// What is typed and picked in search. It is forgotten when search closes.
///
/// Picking a filter's chosen value again removes it.
final class RecipeSearchControllerProvider
    extends $NotifierProvider<RecipeSearchController, SearchCriteria> {
  /// What is typed and picked in search. It is forgotten when search closes.
  ///
  /// Picking a filter's chosen value again removes it.
  RecipeSearchControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recipeSearchControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recipeSearchControllerHash();

  @$internal
  @override
  RecipeSearchController create() => RecipeSearchController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SearchCriteria value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SearchCriteria>(value),
    );
  }
}

String _$recipeSearchControllerHash() =>
    r'07b978c8e4359646f9fab63a6f4c44d649c726a4';

/// What is typed and picked in search. It is forgotten when search closes.
///
/// Picking a filter's chosen value again removes it.

abstract class _$RecipeSearchController extends $Notifier<SearchCriteria> {
  SearchCriteria build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SearchCriteria, SearchCriteria>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SearchCriteria, SearchCriteria>,
              SearchCriteria,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
