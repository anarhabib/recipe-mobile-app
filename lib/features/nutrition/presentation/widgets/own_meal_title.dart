import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_typography.dart';

/// The two-weight headline of the own meal page: "Öz / yeməyim".
class OwnMealTitle extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Semantics(
      header: true,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '${texts.ownMealTitleLight}\n',
              style: AppTypography.headlineLight,
            ),
            TextSpan(
              text: texts.ownMealTitleBold,
              style: AppTypography.headlineBold,
            ),
          ],
        ),
      ),
    );
  }
}
