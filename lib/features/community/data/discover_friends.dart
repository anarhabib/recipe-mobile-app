import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/flags/feature_flags.dart';
import 'package:nush/features/community/data/friend_cards.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'discover_friends.g.dart';

/// The recipes behind "From friends" on Discover, the newest first. What
/// the family shares is on its own page. Null
/// while the community is off, and then there is no such category.
@riverpod
List<Recipe>? discoverFriends(Ref ref) {
  final isOn = ref.watch(
    featureFlagsProvider.select((flags) => flags.isOn(Feature.community)),
  );
  if (!isOn) return null;

  final cards = ref.watch(friendCardsProvider).value ?? const [];

  return [
    for (final card in cards)
      if (!card.post.isForFamily) card.recipe,
  ];
}
