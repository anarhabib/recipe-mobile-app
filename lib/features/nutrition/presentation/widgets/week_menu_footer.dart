import 'package:flutter/widgets.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/knob_button.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/nutrition/presentation/widgets/goals_link.dart';

/// Plans the week menu with or without the shopping.
class WeekMenuFooter extends StatelessWidget {
  const new({required this.onSave, required this.onSavePlan, super.key});

  final VoidCallback onSave;
  final VoidCallback onSavePlan;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return RiseIn(
      order: 3,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          KnobButton(label: texts.weekMenuSave, onTap: onSave),
          GoalsLink(label: texts.weekMenuSavePlan, onTap: onSavePlan),
        ],
      ),
    );
  }
}
