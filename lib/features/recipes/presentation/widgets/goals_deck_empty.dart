import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/empty_note.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/services/goal_fit.dart';

/// In place of the "For my goals" deck when nothing fits: the day is as
/// good as done, or every dish has more kilocalories than are left.
class GoalsDeckEmpty extends StatelessWidget {
  const new({required this.left, super.key});

  /// What is left of today's goals, or null until it is known.
  final Nutrition? left;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final left = this.left;
    final text = switch (left) {
      null => texts.discoverNoRecipes,
      _ when left.calories < GoalFit.minCaloriesLeft => texts.goalsDayDone,
      _ => texts.goalsNoneFit(left.calories.round()),
    };

    return EmptyNote(icon: Icons.track_changes_rounded, text: text);
  }
}
