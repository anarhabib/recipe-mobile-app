import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/cooked/data/recipe_cooks_source.dart';
import 'package:mise/features/cooked/domain/entities/recipe_cooks.dart';
import 'package:mise/features/cooked/presentation/open_cooks.dart';
import 'package:mise/features/cooked/presentation/share_cooked.dart';
import 'package:mise/features/cooked/presentation/widgets/add_cooked_tile.dart';
import 'package:mise/features/cooked/presentation/widgets/cooked_strip_title.dart';
import 'package:mise/features/cooked/presentation/widgets/cooked_tile.dart';

/// Under the ingredients: how many people cooked the recipe, their photos,
/// and a tile to add one's own (animation 44). Nothing until the server has
/// answered, and nothing on the user's own recipe that nobody cooked.
class CookedStrip extends ConsumerWidget {
  const new({required this.recipeId, super.key});

  final String recipeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cooks = ref.watch(recipeCooksProvider(recipeId)).value;
    final canShare = ref.watch(canShareCookedProvider(recipeId));
    if (cooks == null) return const SizedBox.shrink();

    final canAdd = canShare && cooks.mine == null;
    final isEmpty = cooks.count == 0 && cooks.posts.isEmpty;
    if (isEmpty && !canAdd) return const SizedBox.shrink();

    return Padding(
      padding: const .only(top: AppSpacing.gap14),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          RiseIn(child: _title(context, cooks)),
          if (canAdd || cooks.posts.isNotEmpty)
            SingleChildScrollView(
              scrollDirection: .horizontal,
              clipBehavior: .none,
              child: Row(
                spacing: AppSpacing.gap8,
                children: [
                  if (canAdd)
                    RiseIn(
                      order: 1,
                      child: AddCookedTile(
                        onTap: () =>
                            unawaited(shareCooked(context, ref, recipeId)),
                      ),
                    ),
                  for (final (index, post) in cooks.posts.indexed)
                    RiseIn(
                      key: ValueKey(post.id),
                      order: index + (canAdd ? 2 : 1),
                      child: CookedTile(
                        post: post,
                        onTap: () => unawaited(
                          openCooks(context, recipeId, firstPostId: post.id),
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _title(BuildContext context, RecipeCooks cooks) {
    final texts = AppLocalizations.of(context);

    return CookedStripTitle(
      text: cooks.count == 0
          ? texts.cookedTitle
          : texts.cookedCount(cooks.count),
      onTap: cooks.posts.isEmpty
          ? null
          : () => unawaited(openCooks(context, recipeId)),
    );
  }
}
