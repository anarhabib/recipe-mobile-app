import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/flags/feature_flags.dart';
import 'package:mise/features/profile/data/account_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'can_share_recipes.g.dart';

/// Whether the user can show their recipes to followers. Without a `@name`
/// nobody can follow them.
@riverpod
bool canShareRecipes(Ref ref) {
  final isOn = ref.watch(
    featureFlagsProvider.select((flags) => flags.isOn(Feature.community)),
  );
  final hasHandle = ref.watch(
    accountStoreProvider.select((account) => account.handle != null),
  );

  return isOn && hasHandle;
}
