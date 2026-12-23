import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/core/widgets/step_button.dart';

/// ‹ The shown week's dates › above the week strip. The dates change with
/// a short blur.
class WeekSwitch extends StatelessWidget {
  const new({
    required this.week,
    required this.languageCode,
    required this.onBack,
    required this.onAhead,
    super.key,
  });

  /// Monday to Sunday.
  final List<DateTime> week;
  final String languageCode;

  /// Null at the limit.
  final VoidCallback? onBack;
  final VoidCallback? onAhead;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final range = DateFormat.MMMd(languageCode);
    final text = '${range.format(week.first)} – ${range.format(week.last)}';

    return Row(
      children: [
        StepButton(
          icon: Icons.chevron_left_rounded,
          label: texts.diaryWeekBack,
          onTap: onBack,
          fill: colors.surface,
          iconColor: colors.onSurface,
        ),
        Expanded(
          child: BlurSwap(
            child: Text(
              text,
              key: ValueKey(text),
              textAlign: .center,
              style: AppTypography.labelStrong,
            ),
          ),
        ),
        StepButton(
          icon: Icons.chevron_right_rounded,
          label: texts.diaryWeekAhead,
          onTap: onAhead,
          fill: colors.surface,
          iconColor: colors.onSurface,
        ),
      ],
    );
  }
}
