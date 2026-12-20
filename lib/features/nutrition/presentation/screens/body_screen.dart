import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/healthy_only_row.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/nutrition/data/body_profile_store.dart';
import 'package:mise/features/nutrition/data/daily_goals_store.dart';
import 'package:mise/features/nutrition/data/goal_notices_on.dart';
import 'package:mise/features/nutrition/domain/entities/body_profile.dart';
import 'package:mise/features/nutrition/domain/services/goal_calculator.dart';
import 'package:mise/features/nutrition/presentation/body_answers.dart';
import 'package:mise/features/nutrition/presentation/widgets/body_questions.dart';
import 'package:mise/features/nutrition/presentation/widgets/body_result.dart';
import 'package:mise/features/nutrition/presentation/widgets/goals_button.dart';
import 'package:mise/features/nutrition/presentation/widgets/goals_header.dart';
import 'package:mise/features/nutrition/presentation/widgets/goals_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/goals_link.dart';
import 'package:mise/features/recipes/data/healthy_only.dart';

/// Asks about the user's body and aim, and makes their daily goals from it.
///
/// It comes once after Welcome, where it can be skipped, and later from the
/// daily goals page.
class BodyScreen extends ConsumerStatefulWidget {
  const new({this.isFirstStart = false, super.key});

  /// Whether it was opened by Welcome. Then it leads to Discover.
  final bool isFirstStart;

  @override
  ConsumerState<BodyScreen> createState() => _BodyScreenState();
}

class _BodyScreenState extends ConsumerState<BodyScreen> {
  late final _answers = BodyAnswers(ref.read(bodyProfileStoreProvider));

  /// Problems are named only after the first try.
  var _showsProblem = false;

  @override
  void dispose() {
    _answers.dispose();
    super.dispose();
  }

  void _close() {
    if (widget.isFirstStart) return context.goNamed(AppRoute.discover.name);
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.goals.name);
  }

  void _save() {
    final body = _answers.body;
    if (body == null) return setState(() => _showsProblem = true);

    ref.read(bodyProfileStoreProvider.notifier).save(body);
    ref
        .read(dailyGoalsStoreProvider.notifier)
        .replace(GoalCalculator.goalsFor(body));
    unawaited(ref.read(goalNoticesOnProvider.notifier).turnOnFirstTime());
    _close();
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return LightPage(
      onBack: widget.isFirstStart ? null : _close,
      children: [
        RiseIn(
          child: GoalsHeader(title: texts.bodyTitle, text: texts.bodyIntro),
        ),
        if (widget.isFirstStart)
          RiseIn(
            order: 1,
            child: HealthyOnlyRow(
              isOn: ref.watch(healthyOnlyProvider),
              onTap: ref.read(healthyOnlyProvider.notifier).toggle,
            ),
          ),
        ListenableBuilder(
          listenable: _answers,
          builder: (context, _) => Column(
            crossAxisAlignment: .stretch,
            spacing: AppSpacing.gap18,
            children: [
              BodyQuestions(answers: _answers),
              ..._outcome(_answers.body),
            ],
          ),
        ),
        RiseIn(
          order: 5,
          child: GoalsButton(label: texts.bodySave, onTap: _save),
        ),
        if (widget.isFirstStart)
          RiseIn(
            order: 6,
            child: GoalsLink(label: texts.bodySkip, onTap: _close),
          ),
        RiseIn(
          order: 6,
          child: Text(texts.bodyNote, style: AppTypography.caption),
        ),
      ],
    );
  }

  List<Widget> _outcome(BodyProfile? body) {
    return [
      if (body != null)
        RiseIn(
          key: const ValueKey('result'),
          child: BodyResult(body: body),
        ),
      if (body == null && _showsProblem)
        const RiseIn(key: ValueKey('problem'), child: _Problem()),
    ];
  }
}

/// Says which answers are missing or impossible.
class _Problem extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Row(
        crossAxisAlignment: .start,
        spacing: AppSpacing.gap8,
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: GoalsLayout.problemIcon,
            color: AppPalette.of(context).tomato,
          ),
          Expanded(
            child: Text(
              AppLocalizations.of(context).bodyProblem,
              style: AppTypography.label,
            ),
          ),
        ],
      ),
    );
  }
}
