import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/flags/feature_flags.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/add_choice_row.dart';

/// Under the "From my pantry" deck: opens the AI's idea. Takes no place
/// while the feature is off.
class PantryIdeaRow extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOn = ref.watch(
      featureFlagsProvider.select((flags) => flags.isOn(Feature.pantryIdea)),
    );
    if (!isOn) return const SizedBox.shrink();

    final texts = AppLocalizations.of(context);

    return Padding(
      padding: const .only(top: AppSpacing.gap16),
      child: AddChoiceRow(
        icon: Icons.lightbulb_outline_rounded,
        title: texts.ideaRow,
        text: texts.ideaRowText,
        isPlus: true,
        onTap: () => unawaited(context.pushNamed(AppRoute.pantryIdea.name)),
      ),
    );
  }
}
