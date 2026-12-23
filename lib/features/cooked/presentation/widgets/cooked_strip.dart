import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/cooked/data/recipe_cooks_source.dart';
import 'package:nush/features/cooked/domain/entities/recipe_cooks.dart';
import 'package:nush/features/cooked/presentation/open_cooks.dart';
import 'package:nush/features/cooked/presentation/share_cooked.dart';
import 'package:nush/features/cooked/presentation/widgets/add_cooked_button.dart';
import 'package:nush/features/cooked/presentation/widgets/cooked_photo_row.dart';
import 'package:nush/features/cooked/presentation/widgets/cooked_strip_title.dart';

/// Under the ingredients: how many people cooked the recipe, their photos,
/// and a button to add one's own (animation 44). Nothing until the server has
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
          if (cooks.posts.isNotEmpty)
            CookedPhotoRow(recipeId: recipeId, posts: cooks.posts),
          if (canAdd)
            RiseIn(
              order: cooks.posts.length + 1,
              child: Padding(
                padding: .only(top: cooks.posts.isEmpty ? 0 : AppSpacing.gap8),
                child: AddCookedButton(
                  onTap: () => unawaited(shareCooked(context, ref, recipeId)),
                ),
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
