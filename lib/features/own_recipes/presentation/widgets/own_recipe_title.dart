import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:mise/features/own_recipes/domain/entities/remix_source.dart';
import 'package:mise/features/own_recipes/presentation/widgets/remix_credit.dart';

/// The title of the recipe form: a new recipe, a new remix, or a recipe that
/// is changed. Under it, whose recipe a remix was made from.
class OwnRecipeTitle extends StatelessWidget {
  const new({required this.isNew, required this.remixOf, super.key});

  final bool isNew;

  /// Null for a recipe that isn't a remix.
  final RemixSource? remixOf;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final remixOf = this.remixOf;
    final (light, bold) = switch ((isNew, remixOf)) {
      (false, _) => (texts.ownRecipeEditLight, texts.ownRecipeEditBold),
      (true, null) => (texts.ownRecipeNewLight, texts.ownRecipeNewBold),
      (true, _) => (texts.remixNewLight, texts.remixNewBold),
    };

    return RiseIn(
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap6,
        children: [
          TwoLineTitle(light: light, bold: bold),
          if (remixOf != null) RemixCredit(source: remixOf),
        ],
      ),
    );
  }
}
