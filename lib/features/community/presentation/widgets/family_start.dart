import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/content_width.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/community/presentation/widgets/family_code_form.dart';
import 'package:mise/features/community/presentation/widgets/family_name_form.dart';
import 'package:mise/features/food_ai/presentation/widgets/two_line_title.dart';

/// The family page before the user has one: what it is for, starting one,
/// and joining with a code.
class FamilyStart extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return ContentWidth(
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap18,
        children: [
          RiseIn(
            child: TwoLineTitle(
              light: texts.familyLight,
              bold: texts.familyBold,
            ),
          ),
          RiseIn(
            order: 1,
            child: Text(texts.familyAbout, style: AppTypography.body),
          ),
          const RiseIn(order: 2, child: FamilyNameForm()),
          const RiseIn(order: 3, child: FamilyCodeForm()),
        ],
      ),
    );
  }
}
