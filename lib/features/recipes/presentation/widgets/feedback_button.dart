import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/features/recipes/data/repositories/recipe_feedback_repository_provider.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_feedback.dart';
import 'package:nush/features/recipes/presentation/widgets/feedback_sheet.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_action_button.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// "Give feedback" under the ingredients. Opens the feedback sheet and sends
/// what the user wrote. Nobody else in the app sees it.
class FeedbackButton extends ConsumerWidget {
  const new({required this.recipe, required this.languageCode, super.key});

  final Recipe recipe;
  final String languageCode;

  Future<void> _open(BuildContext context, WidgetRef ref) async {
    final repository = ref.read(recipeFeedbackRepositoryProvider);

    final isSent = await showLightSheet<bool>(
      context,
      FeedbackSheet(
        dish: recipe.title.resolve(languageCode),
        onSend: (kind, note) async {
          final result = await repository.send(
            RecipeFeedback(
              recipeId: recipe.id,
              kind: kind,
              languageCode: languageCode,
              note: note,
            ),
          );

          return result is Ok;
        },
      ),
    );
    if (isSent != true || !context.mounted) return;

    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.feedbackThanks,
      message: texts.feedbackThanksMore,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;

    return RecipeActionButton(
      icon: Icons.chat_bubble_outline_rounded,
      label: AppLocalizations.of(context).feedbackButton,
      fill: colors.surface.withValues(alpha: RecipeDetailLayout.howToFill),
      contentColor: colors.onSurface,
      tinted: false,
      onTap: () => unawaited(_open(context, ref)),
    );
  }
}
