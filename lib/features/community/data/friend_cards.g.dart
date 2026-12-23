// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friend_cards.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The friends' recipes that are still shared, ready for photo cards, the
/// newest first. Throws the failure when the ingredients can't be read.

@ProviderFor(friendCards)
final friendCardsProvider = FriendCardsProvider._();

/// The friends' recipes that are still shared, ready for photo cards, the
/// newest first. Throws the failure when the ingredients can't be read.

final class FriendCardsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<FriendCard>>,
          List<FriendCard>,
          FutureOr<List<FriendCard>>
        >
    with $FutureModifier<List<FriendCard>>, $FutureProvider<List<FriendCard>> {
  /// The friends' recipes that are still shared, ready for photo cards, the
  /// newest first. Throws the failure when the ingredients can't be read.
  FriendCardsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'friendCardsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$friendCardsHash();

  @$internal
  @override
  $FutureProviderElement<List<FriendCard>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<FriendCard>> create(Ref ref) {
    return friendCards(ref);
  }
}

String _$friendCardsHash() => r'613384557c0f06fc5da7d5bd2f85c172ac4e1297';

/// The friend's post behind [recipeId], or null for every other recipe.

@ProviderFor(friendPost)
final friendPostProvider = FriendPostFamily._();

/// The friend's post behind [recipeId], or null for every other recipe.

final class FriendPostProvider
    extends $FunctionalProvider<FriendRecipe?, FriendRecipe?, FriendRecipe?>
    with $Provider<FriendRecipe?> {
  /// The friend's post behind [recipeId], or null for every other recipe.
  FriendPostProvider._({
    required FriendPostFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'friendPostProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$friendPostHash();

  @override
  String toString() {
    return r'friendPostProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<FriendRecipe?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FriendRecipe? create(Ref ref) {
    final argument = this.argument as String;
    return friendPost(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FriendRecipe? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FriendRecipe?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FriendPostProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$friendPostHash() => r'7e66660c5a9e688fd0963389f7372fe49941768b';

/// The friend's post behind [recipeId], or null for every other recipe.

final class FriendPostFamily extends $Family
    with $FunctionalFamilyOverride<FriendRecipe?, String> {
  FriendPostFamily._()
    : super(
        retry: null,
        name: r'friendPostProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The friend's post behind [recipeId], or null for every other recipe.

  FriendPostProvider call(String recipeId) =>
      FriendPostProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'friendPostProvider';
}
