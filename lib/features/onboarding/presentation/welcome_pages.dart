import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';

/// What one page of Welcome says: a headline in two weights, and the
/// features it presents, each with an icon.
typedef WelcomePageTexts = ({
  String light,
  String bold,
  List<(IconData, String)> features,
});

/// The pages of Welcome in the app's language: recipes, the diary, the
/// basket, and Nush Plus.
List<WelcomePageTexts> welcomePages(AppLocalizations texts) {
  return [
    (
      light: texts.welcomeRecipesLight,
      bold: texts.welcomeRecipesBold,
      features: [
        (Icons.explore_outlined, texts.welcomeRecipesFind),
        (Icons.timer_outlined, texts.welcomeRecipesCook),
        (Icons.edit_outlined, texts.welcomeRecipesOwn),
      ],
    ),
    (
      light: texts.welcomeDiaryLight,
      bold: texts.welcomeDiaryBold,
      features: [
        (Icons.local_fire_department_outlined, texts.welcomeDiaryNutrition),
        (Icons.article_outlined, texts.welcomeDiaryLog),
        (Icons.calendar_month_outlined, texts.welcomeDiaryPlan),
      ],
    ),
    (
      light: texts.welcomeBasketLight,
      bold: texts.welcomeBasketBold,
      features: [
        (Icons.shopping_basket_outlined, texts.welcomeBasketList),
        (Icons.kitchen_outlined, texts.welcomeBasketPantry),
        (Icons.share_outlined, texts.welcomeBasketShare),
      ],
    ),
    (
      light: texts.welcomePlusLight,
      bold: texts.welcomePlusBold,
      features: [
        (Icons.auto_awesome_outlined, texts.welcomePlusWeekMenu),
        (Icons.photo_camera_outlined, texts.welcomePlusPlate),
        (Icons.kitchen_outlined, texts.welcomePlusFridge),
      ],
    ),
  ];
}
