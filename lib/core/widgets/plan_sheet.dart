import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/choice_chip_row.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/core/widgets/sheet_grab.dart';

/// What the user picked on the plan sheet: a day and the place of a meal of
/// the day in the list it was given.
typedef PlanChoice = ({DateTime day, int slotIndex});

/// Asks on which of [days] and at which meal of the day ([slotNames]) to
/// plan [dish] (`design/screens/Planner.dc.html`, screen 3). The first of
/// [days] is shown as today. Gives null when the sheet was closed.
Future<PlanChoice?> showPlanSheet(
  BuildContext context, {
  required String dish,
  required List<DateTime> days,
  required DateTime firstDay,
  required List<String> slotNames,
  required int firstSlot,
  required String languageCode,
}) {
  return showLightSheet<PlanChoice>(
    context,
    PlanSheet(
      dish: dish,
      days: days,
      firstDay: firstDay,
      slotNames: slotNames,
      firstSlot: firstSlot,
      languageCode: languageCode,
    ),
  );
}

class PlanSheet extends StatefulWidget {
  const new({
    required this.dish,
    required this.days,
    required this.firstDay,
    required this.slotNames,
    required this.firstSlot,
    required this.languageCode,
    super.key,
  });

  final String dish;
  final List<DateTime> days;
  final DateTime firstDay;
  final List<String> slotNames;
  final int firstSlot;
  final String languageCode;

  @override
  State<PlanSheet> createState() => _PlanSheetState();
}

class _PlanSheetState extends State<PlanSheet> {
  late int _day = math.max(0, widget.days.indexOf(widget.firstDay));
  late int _slot = widget.firstSlot;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final bottom = MediaQuery.paddingOf(context).bottom;

    return SingleChildScrollView(
      padding: .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.gap10,
        AppSpacing.screenSide,
        AppSpacing.gap22 + bottom,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: .min,
        spacing: AppSpacing.gap14,
        children: [
          const SheetGrab(),
          Semantics(
            header: true,
            child: Text(texts.planSheetTitle, style: AppTypography.h2),
          ),
          Text(widget.dish, style: AppTypography.body),
          _Days(
            days: widget.days,
            selectedIndex: _day,
            languageCode: widget.languageCode,
            onSelected: (index) => setState(() => _day = index),
          ),
          ChoiceChipRow(
            count: widget.slotNames.length,
            selectedIndex: _slot,
            onSelected: (index) => setState(() => _slot = index),
            chipBuilder: (context, index, color) => Text(
              widget.slotNames[index],
              style: AppTypography.label.copyWith(color: color),
            ),
          ),
          const SizedBox(height: AppSpacing.gap6),
          _PlanButton(
            label: texts.planSheetButton,
            onTap: () =>
                Navigator.of(context)
                    .pop((day: widget.days[_day], slotIndex: _slot)),
          ),
        ],
      ),
    );
  }
}

/// The days as chips: the short weekday over the date, today as a word.
class _Days extends StatelessWidget {
  const new({
    required this.days,
    required this.selectedIndex,
    required this.languageCode,
    required this.onSelected,
  });

  final List<DateTime> days;
  final int selectedIndex;
  final String languageCode;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final weekday = DateFormat.E(languageCode);
    final date = DateFormat.d(languageCode);

    return ChoiceChipRow(
      count: days.length,
      selectedIndex: selectedIndex,
      onSelected: onSelected,
      chipBuilder: (context, index, color) => Column(
        mainAxisSize: .min,
        children: [
          Text(
            index == 0 ? texts.planToday : weekday.format(days[index]),
            style: AppTypography.micro.copyWith(color: color),
          ),
          Text(
            date.format(days[index]),
            style: AppTypography.labelStrong.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

/// The wide ink button at the bottom.
class _PlanButton extends StatelessWidget {
  const new({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      child: Container(
        height: AppSpacing.ctaHeight,
        alignment: .center,
        decoration: ShapeDecoration(
          color: colors.inverseSurface,
          shape: const StadiumBorder(),
        ),
        child: Text(
          label,
          style: AppTypography.button.copyWith(color: colors.onInverseSurface),
        ),
      ),
    );
  }
}
