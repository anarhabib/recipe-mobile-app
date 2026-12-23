// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discover_friends.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The recipes behind "From friends" on Discover, the newest first. What
/// the family shares is on its own page. Null
/// while the community is off, and then there is no such category.

@ProviderFor(discoverFriends)
final discoverFriendsProvider = DiscoverFriendsProvider._();

/// The recipes behind "From friends" on Discover, the newest first. What
/// the family shares is on its own page. Null
/// while the community is off, and then there is no such category.

final class DiscoverFriendsProvider
    extends $FunctionalProvider<List<Recipe>?, List<Recipe>?, List<Recipe>?>
    with $Provider<List<Recipe>?> {
  /// The recipes behind "From friends" on Discover, the newest first. What
  /// the family shares is on its own page. Null
  /// while the community is off, and then there is no such category.
  DiscoverFriendsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'discoverFriendsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$discoverFriendsHash();

  @$internal
  @override
  $ProviderElement<List<Recipe>?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Recipe>? create(Ref ref) {
    return discoverFriends(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Recipe>? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Recipe>?>(value),
    );
  }
}

String _$discoverFriendsHash() => r'f9f9d755146f0d75886aeafae102f45a55bfd7ac';
