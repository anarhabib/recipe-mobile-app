import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/nutrition/data/repositories/ingredient_request_repository_provider.dart';
import 'package:nush/features/nutrition/presentation/widgets/ingredient_request_sheet.dart';

/// "Not in the list?" under the ingredient search. Asks for the name and
/// sends it to us.
class MissingIngredientLink extends ConsumerWidget {
  const new({required this.query, required this.languageCode, super.key});

  /// What the user searched for; the sheet starts with it.
  final String query;
  final String languageCode;

  Future<void> _open(BuildContext context, WidgetRef ref) async {
    final repository = ref.read(ingredientRequestRepositoryProvider);

    final isSent = await showLightSheet<bool>(
      context,
      IngredientRequestSheet(
        name: query.trim(),
        onSend: (name) async {
          final result = await repository.send(
            name,
            languageCode: languageCode,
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
      message: texts.ingredientRequestSent,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = Theme.of(context).colorScheme.onSurfaceVariant;

    return Pressable(
      onTap: () => unawaited(_open(context, ref)),
      child: SizedBox(
        height: AppSpacing.tapTarget,
        child: Center(
          child: Text(
            AppLocalizations.of(context).ingredientMissing,
            style: AppTypography.label.copyWith(
              color: color,
              decoration: .underline,
              decorationColor: color,
            ),
          ),
        ),
      ),
    );
  }
}
