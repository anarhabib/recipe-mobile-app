// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_recipes.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The recipes the user wrote, the newest first, with drafts and deleted
/// ones. Saved on the phone and in the account. They are the user's own
/// data, so nothing here is ever deleted for space.

@ProviderFor(OwnRecipes)
final ownRecipesProvider = OwnRecipesProvider._();

/// The recipes the user wrote, the newest first, with drafts and deleted
/// ones. Saved on the phone and in the account. They are the user's own
/// data, so nothing here is ever deleted for space.
final class OwnRecipesProvider
    extends $NotifierProvider<OwnRecipes, List<OwnRecipe>> {
  /// The recipes the user wrote, the newest first, with drafts and deleted
  /// ones. Saved on the phone and in the account. They are the user's own
  /// data, so nothing here is ever deleted for space.
  OwnRecipesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownRecipesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownRecipesHash();

  @$internal
  @override
  OwnRecipes create() => OwnRecipes();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<OwnRecipe> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<OwnRecipe>>(value),
    );
  }
}

String _$ownRecipesHash() => r'19c12afb18031d5b273689397376b1bf44127283';

/// The recipes the user wrote, the newest first, with drafts and deleted
/// ones. Saved on the phone and in the account. They are the user's own
/// data, so nothing here is ever deleted for space.

abstract class _$OwnRecipes extends $Notifier<List<OwnRecipe>> {
  List<OwnRecipe> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<OwnRecipe>, List<OwnRecipe>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<OwnRecipe>, List<OwnRecipe>>,
              List<OwnRecipe>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
