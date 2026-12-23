import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/amount_stepper.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/light_sheet.dart';
import 'package:mise/core/widgets/section_title.dart';
import 'package:mise/core/widgets/sheet_grab.dart';
import 'package:mise/core/widgets/wide_button.dart';
import 'package:mise/features/own_recipes/domain/entities/own_step.dart';
import 'package:mise/features/own_recipes/domain/services/own_recipe_edits.dart';
import 'package:mise/features/own_recipes/presentation/widgets/own_recipe_layout.dart';

/// Asks what to do in step [number], and for a timer
/// (`design/screens/OwnRecipe.dc.html`, screen 4). Without [step] it is a
/// new one. Gives null when the sheet was closed or nothing was written.
Future<OwnStep?> showOwnStepSheet(
  BuildContext context, {
  required int number,
  OwnStep? step,
}) {
  return showLightSheet<OwnStep>(
    context,
    OwnStepSheet(number: number, step: step),
  );
}

class OwnStepSheet extends StatefulWidget {
  const new({required this.number, this.step, super.key});

  final int number;
  final OwnStep? step;

  @override
  State<OwnStepSheet> createState() => _OwnStepSheetState();
}

class _OwnStepSheetState extends State<OwnStepSheet> {
  late final _text = TextEditingController(text: widget.step?.text);
  late int? _minutes = widget.step?.timerMinutes;
  var _rose = true;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _changeTimer({required bool isMore}) {
    setState(() {
      _rose = isMore;
      _minutes = OwnRecipeEdits.nextTimer(_minutes, isMore: isMore);
    });
  }

  void _done() {
    final text = _text.text.trim();

    Navigator.of(context)
        .pop(text.isEmpty ? null : OwnStep(text: text, timerMinutes: _minutes));
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final bottom = MediaQuery.paddingOf(context).bottom;
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;

    return SingleChildScrollView(
      padding: .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.gap10,
        AppSpacing.screenSide,
        AppSpacing.gap22 + bottom + keyboard,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: .min,
        spacing: AppSpacing.gap14,
        children: [
          const SheetGrab(),
          SectionTitle(texts.ownRecipeStepNumber(widget.number)),
          _StepField(controller: _text, isNew: widget.step == null),
          _TimerRow(minutes: _minutes, rose: _rose, onChange: _changeTimer),
          WideButton(label: texts.ownMealAmountDone, onTap: _done),
        ],
      ),
    );
  }
}

class _StepField extends StatelessWidget {
  const new({required this.controller, required this.isNew});

  final TextEditingController controller;

  /// Opens the keyboard at once, because there is nothing to read yet.
  final bool isNew;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return GlassSurface(
      borderRadius: AppRadii.listCardLarge,
      fill: colors.surface.withValues(alpha: AppGlass.fieldFill),
      blurred: false,
      child: TextField(
        controller: controller,
        autofocus: isNew,
        minLines: OwnRecipeLayout.stepLines,
        maxLines: OwnRecipeLayout.stepMostLines,
        style: AppTypography.body.copyWith(color: colors.onSurface),
        textCapitalization: .sentences,
        inputFormatters: [
          LengthLimitingTextInputFormatter(OwnRecipeEdits.maxStepLength),
        ],
        decoration: InputDecoration(
          hintText: AppLocalizations.of(context).ownRecipeStepText,
          hintStyle: AppTypography.body.copyWith(
            color: colors.onSurfaceVariant,
          ),
          border: InputBorder.none,
          contentPadding: const .all(AppSpacing.gap18),
        ),
      ),
    );
  }
}

class _TimerRow extends StatelessWidget {
  const new({
    required this.minutes,
    required this.rose,
    required this.onChange,
  });

  final int? minutes;
  final bool rose;
  final void Function({required bool isMore}) onChange;

  static const _none = '–';

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final minutes = this.minutes;

    return Row(
      spacing: AppSpacing.gap12,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(texts.ownRecipeTimer, style: AppTypography.labelStrong),
              Text(
                texts.ownRecipeTimerMore,
                style: AppTypography.caption.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        AmountStepper(
          amount: minutes == null ? _none : '$minutes',
          unit: minutes == null
              ? texts.ownRecipeTimerNone
              : texts.ownRecipeMinutes,
          rose: rose,
          amountWidth: OwnRecipeLayout.timerWidth,
          lessLabel: texts.ownRecipeTimeLess,
          moreLabel: texts.ownRecipeTimeMore,
          onLess: minutes == null ? null : () => onChange(isMore: false),
          onMore: (minutes ?? 0) < OwnRecipeEdits.maxTimer
              ? () => onChange(isMore: true)
              : null,
        ),
      ],
    );
  }
}
