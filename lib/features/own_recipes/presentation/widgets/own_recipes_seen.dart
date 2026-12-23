import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/community/data/hidden_content.dart';
import 'package:mise/features/own_recipes/data/own_recipes.dart';
import 'package:mise/features/own_recipes/presentation/widgets/own_recipe_layout.dart';

/// Under the title of the user's recipes: a lock and "Only you can see
/// them", or how many of them followers can see.
class OwnRecipesSeen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    final hidden = ref.watch(hiddenContentProvider).value ?? const {};
    final shared = ref
        .watch(ownRecipesProvider)
        .where((own) => own.isPublished && !hidden.containsKey(own.id))
        .length;

    return Row(
      spacing: AppSpacing.gap6,
      children: [
        Icon(
          shared == 0 ? Icons.lock_outline_rounded : Icons.group_outlined,
          size: OwnRecipeLayout.lockIcon,
          color: muted,
        ),
        Expanded(
          child: Text(
            shared == 0
                ? texts.ownRecipesPrivate
                : texts.ownRecipesShared(shared),
            style: AppTypography.caption.copyWith(color: muted),
          ),
        ),
      ],
    );
  }
}
