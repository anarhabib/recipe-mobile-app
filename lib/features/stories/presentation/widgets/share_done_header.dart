import 'package:flutter/widgets.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_typography.dart';

/// "Done · 6 steps" and "Enjoy your meal!" over the dish's photo.
class ShareDoneHeader extends StatelessWidget {
  const new({required this.stepCount, super.key});

  final int stepCount;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          texts.shareDoneSteps(stepCount),
          style: AppTypography.caption.copyWith(color: AppColors.onDark),
        ),
        Text(
          texts.shareDoneTitle,
          style: AppTypography.h1.copyWith(color: AppColors.onDark),
        ),
      ],
    );
  }
}
