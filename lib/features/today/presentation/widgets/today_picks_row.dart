import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/add_choice_row.dart';

/// Under the "From my pantry" deck: opens today's dishes.
class TodayPicksRow extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Padding(
      padding: const .only(top: AppSpacing.gap16),
      child: AddChoiceRow(
        icon: Icons.lightbulb_outline_rounded,
        title: texts.todayRow,
        text: texts.todayRowText,
        onTap: () => unawaited(context.pushNamed(AppRoute.todayPicks.name)),
      ),
    );
  }
}
