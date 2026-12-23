import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/food_ai/presentation/widgets/two_line_title.dart';

/// The title of the recipe form: a new recipe, or one that is changed.
class OwnRecipeTitle extends StatelessWidget {
  const new({required this.isNew, super.key});

  final bool isNew;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return RiseIn(
      child: TwoLineTitle(
        light: isNew ? texts.ownRecipeNewLight : texts.ownRecipeEditLight,
        bold: isNew ? texts.ownRecipeNewBold : texts.ownRecipeEditBold,
      ),
    );
  }
}
