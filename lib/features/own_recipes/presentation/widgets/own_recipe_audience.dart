import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/community/data/hidden_content.dart';
import 'package:nush/features/community/data/my_family.dart';
import 'package:nush/features/community/presentation/hidden_text.dart';
import 'package:nush/features/community/presentation/say_community_failed.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/own_recipes/domain/entities/recipe_audience.dart';
import 'package:nush/features/own_recipes/presentation/widgets/titled_pills.dart';

/// Who sees the [recipe]: only the user, their family, or their followers.
/// When it is hidden from them, it says why.
class OwnRecipeAudience extends ConsumerWidget {
  const new({required this.recipe, required this.onChanged, super.key});

  final OwnRecipe recipe;
  final ValueChanged<RecipeAudience> onChanged;

  /// Without a family yet, "Family" first opens the page that starts one.
  Future<void> _pick(
    BuildContext context,
    WidgetRef ref,
    RecipeAudience audience,
  ) async {
    if (audience == .family && !await _hasFamily(context, ref)) return;
    if (context.mounted) onChanged(audience);
  }

  Future<bool> _hasFamily(BuildContext context, WidgetRef ref) async {
    try {
      if (await ref.read(myFamilyProvider.future) != null) return true;
      if (!context.mounted) return false;

      await context.pushNamed(AppRoute.family.name);
      if (!context.mounted) return false;

      return await ref.read(myFamilyProvider.future) != null;
    } on Failure {
      if (context.mounted) sayCommunityFailed(context);

      return false;
    }
  }

  String _noteOf(AppLocalizations texts) {
    return recipe.audience == .family
        ? texts.ownRecipeFamilyNote
        : texts.ownRecipeFollowersNote;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    // Known before the user picks, so the choice is made at once.
    ref.listen(myFamilyProvider, (_, _) {});
    final hidden = ref.watch(hiddenContentProvider).value?[recipe.id];

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap6,
      children: [
        TitledPills(
          title: texts.ownRecipeAudience,
          values: RecipeAudience.values,
          nameOf: (audience) => switch (audience) {
            .onlyMe => texts.ownRecipeOnlyMe,
            .family => texts.ownRecipeFamily,
            .followers => texts.ownRecipeFollowers,
          },
          selected: recipe.audience,
          onSelected: (audience) => unawaited(_pick(context, ref, audience)),
        ),
        if (recipe.isShared)
          Text(
            hidden == null ? _noteOf(texts) : HiddenText.long(texts, hidden),
            style: AppTypography.caption.copyWith(
              color: hidden == null ? colors.onSurfaceVariant : colors.error,
            ),
          ),
      ],
    );
  }
}
