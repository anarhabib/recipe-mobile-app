import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/recipes/data/healthy_only.dart';
import 'package:nush/features/recipes/domain/entities/health_warning.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/healthy_check.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// What a serving has a lot of, such as "A lot of salt: 2.5 g per serving", and
/// for a healthy dish what to use less of. Only for someone who asked for
/// healthy dishes.
class HealthNote extends ConsumerWidget {
  const new({required this.recipe, required this.languageCode, super.key});

  final Recipe recipe;
  final String languageCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(healthyOnlyProvider)) return const SizedBox.shrink();

    final warnings = HealthyCheck.warningsOf(recipe);
    if (warnings.isEmpty) return const SizedBox.shrink();

    final texts = AppLocalizations.of(context);
    // A set, because cheese can bring both the salt and the fat.
    final useLess = {
      if (HealthyCheck.isHealthy(recipe))
        for (final it in warnings) ?it.useLess?.name.resolve(languageCode),
    };

    return Padding(
      padding: const .only(top: AppSpacing.gap10),
      child: Row(
        crossAxisAlignment: .start,
        spacing: AppSpacing.gap8,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            size: RecipeDetailLayout.noteIcon,
          ),
          Expanded(
            child: Text(
              [
                for (final it in warnings) _textOf(it, texts),
                if (useLess.isNotEmpty) texts.noteLess(useLess.join(', ')),
              ].join('\n'),
              style: AppTypography.caption,
            ),
          ),
        ],
      ),
    );
  }

  String _textOf(HealthWarning warning, AppLocalizations texts) {
    final grams = NumberFormat('0.0', languageCode).format(warning.grams);

    return switch (warning.limit) {
      .salt => texts.noteSalt(grams),
      .saturates => texts.noteSaturates(grams),
      .addedSugar => texts.noteSugar(grams),
    };
  }
}
