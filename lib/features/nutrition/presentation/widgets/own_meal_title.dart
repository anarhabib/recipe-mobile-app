import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_typography.dart';

/// The two-weight headline of the own meal page: "Öz / yeməyim", or for a
/// meal from a photo "Şəkildən / tapdıqlarım".
class OwnMealTitle extends StatelessWidget {
  const new({required this.isEstimate, super.key});

  final bool isEstimate;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Semantics(
      header: true,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: isEstimate
                  ? '${texts.platePhotoFoundLight}\n'
                  : '${texts.ownMealTitleLight}\n',
              style: AppTypography.headlineLight,
            ),
            TextSpan(
              text: isEstimate
                  ? texts.platePhotoFoundBold
                  : texts.ownMealTitleBold,
              style: AppTypography.headlineBold,
            ),
          ],
        ),
      ),
    );
  }
}
