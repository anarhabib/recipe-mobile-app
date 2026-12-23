// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discover_friends.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The recipes behind "From friends" on Discover, the newest first. Null
/// while the community is off, and then there is no such category.

@ProviderFor(discoverFriends)
final discoverFriendsProvider = DiscoverFriendsProvider._();

/// The recipes behind "From friends" on Discover, the newest first. Null
/// while the community is off, and then there is no such category.

final class DiscoverFriendsProvider
    extends $FunctionalProvider<List<Recipe>?, List<Recipe>?, List<Recipe>?>
    with $Provider<List<Recipe>?> {
  /// The recipes behind "From friends" on Discover, the newest first. Null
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

String _$discoverFriendsHash() => r'139ace6f5413f3c4af633c32f0fd26fe0761c11b';
