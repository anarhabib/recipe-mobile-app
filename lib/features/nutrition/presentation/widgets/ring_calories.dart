import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/rolling_number.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_layout.dart';

/// The day's calories in the middle of the rings, rolling to a new number
/// (animation 18). A wide number shrinks to stay inside the inner ring.
class RingCalories extends StatelessWidget {
  const new({required this.calories, required this.languageCode, super.key});

  final int calories;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return SizedBox(
      width: DiaryLayout.ringTextWidth,
      child: FittedBox(
        fit: .scaleDown,
        child: Column(
          children: [
            RollingNumber(
              value: calories,
              format: NumberFormat.decimalPattern(languageCode),
              style: AppTypography.ringNumber,
              semanticLabel: texts.diaryKcal(calories),
            ),
            ExcludeSemantics(
              child: Text(texts.diaryEaten, style: AppTypography.micro),
            ),
          ],
        ),
      ),
    );
  }
}
