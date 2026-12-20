import 'package:flutter/widgets.dart';

/// What the buttons in the sheet do, handed down from the screen.
class RecipeSheetActions {
  const new({
    required this.addServing,
    required this.removeServing,
    required this.toggleHave,
    required this.keepAtHome,
    required this.howToMake,
    required this.addMissing,
    required this.openBasket,
    required this.logMeal,
    required this.openDiary,
    required this.planMeal,
  });

  final VoidCallback addServing;
  final VoidCallback removeServing;
  final ValueChanged<String> toggleHave;
  final VoidCallback keepAtHome;
  final VoidCallback howToMake;
  final ValueChanged<BuildContext> addMissing;
  final VoidCallback openBasket;
  final VoidCallback logMeal;
  final VoidCallback openDiary;
  final VoidCallback planMeal;
}
