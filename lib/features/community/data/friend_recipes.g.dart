// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friend_recipes.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the people the user follows and the family have shared, the newest
/// first. Saved on
/// the phone, so a friend's dish can be cooked without internet. The server
/// sends at most 200, and the ones the user keeps somewhere.
///
/// `FriendSync` decides when it is loaded.

@ProviderFor(FriendRecipes)
final friendRecipesProvider = FriendRecipesProvider._();

/// What the people the user follows and the family have shared, the newest
/// first. Saved on
/// the phone, so a friend's dish can be cooked without internet. The server
/// sends at most 200, and the ones the user keeps somewhere.
///
/// `FriendSync` decides when it is loaded.
final class FriendRecipesProvider
    extends $NotifierProvider<FriendRecipes, List<FriendRecipe>> {
  /// What the people the user follows and the family have shared, the newest
  /// first. Saved on
  /// the phone, so a friend's dish can be cooked without internet. The server
  /// sends at most 200, and the ones the user keeps somewhere.
  ///
  /// `FriendSync` decides when it is loaded.
  FriendRecipesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'friendRecipesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$friendRecipesHash();

  @$internal
  @override
  FriendRecipes create() => FriendRecipes();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<FriendRecipe> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<FriendRecipe>>(value),
    );
  }
}

String _$friendRecipesHash() => r'2eec601fbd7f3831861f2e65ffefe2902b4546b6';

/// What the people the user follows and the family have shared, the newest
/// first. Saved on
/// the phone, so a friend's dish can be cooked without internet. The server
/// sends at most 200, and the ones the user keeps somewhere.
///
/// `FriendSync` decides when it is loaded.

abstract class _$FriendRecipes extends $Notifier<List<FriendRecipe>> {
  List<FriendRecipe> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<FriendRecipe>, List<FriendRecipe>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<FriendRecipe>, List<FriendRecipe>>,
              List<FriendRecipe>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
