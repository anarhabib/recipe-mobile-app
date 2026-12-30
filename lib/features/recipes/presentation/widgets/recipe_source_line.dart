import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/utils/link_opener.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/recipes/domain/entities/recipe_source.dart';

/// Names who the recipe or its photo comes from, with a link to their page.
class RecipeSourceLine extends ConsumerWidget {
  const new({required this.source, super.key});

  static const _minTouchHeight = 44.0;

  final RecipeSource source;

  Future<void> _open(BuildContext context, WidgetRef ref) async {
    final isOpen = await ref.read(linkOpenerProvider)(source.url);
    if (isOpen || !context.mounted) return;

    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.linkOpenError,
      message: texts.linkOpenErrorMore,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final label = switch (source.covers) {
      .recipeAndPhoto => texts.recipeSourceBoth(source.name),
      .recipe => texts.recipeSourceRecipe(source.name),
      .photo => texts.recipeSourcePhoto(source.name),
    };

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          label,
          style: AppTypography.label.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.gap8),
        Pressable(
          onTap: () => unawaited(_open(context, ref)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: _minTouchHeight),
            child: Align(
              alignment: .centerLeft,
              widthFactor: 1,
              heightFactor: 1,
              child: Text(
                '${source.url.host.replaceFirst('www.', '')} ↗',
                style: AppTypography.labelStrong.copyWith(
                  color: colors.onSurface,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
