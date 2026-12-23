import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/switch_row.dart';
import 'package:nush/features/nutrition/data/goal_notices_on.dart';

/// The switch for notifications about the calorie goal.
class GoalNoticesRow extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);

    return SwitchRow(
      icon: Icons.notifications_none_rounded,
      title: texts.goalNotices,
      detail: texts.goalNoticesMore,
      isOn: ref.watch(goalNoticesOnProvider),
      onTap: () => unawaited(ref.read(goalNoticesOnProvider.notifier).toggle()),
    );
  }
}
