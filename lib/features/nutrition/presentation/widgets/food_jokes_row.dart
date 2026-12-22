import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/switch_row.dart';
import 'package:mise/features/nutrition/data/food_jokes_on.dart';

/// The switch for the jokes about meals that aren't healthy.
class FoodJokesRow extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);

    return SwitchRow(
      icon: Icons.sentiment_satisfied_alt_rounded,
      title: texts.foodJokes,
      detail: texts.foodJokesMore,
      isOn: ref.watch(foodJokesOnProvider),
      onTap: ref.read(foodJokesOnProvider.notifier).toggle,
    );
  }
}
