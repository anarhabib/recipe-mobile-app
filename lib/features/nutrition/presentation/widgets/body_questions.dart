import 'package:flutter/widgets.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/nutrition/domain/entities/activity_level.dart';
import 'package:nush/features/nutrition/domain/entities/body_sex.dart';
import 'package:nush/features/nutrition/domain/entities/weight_aim.dart';
import 'package:nush/features/nutrition/domain/services/goal_calculator.dart';
import 'package:nush/features/nutrition/presentation/body_answers.dart';
import 'package:nush/features/nutrition/presentation/widgets/body_number_row.dart';
import 'package:nush/features/nutrition/presentation/widgets/goal_choice.dart';
import 'package:nush/features/nutrition/presentation/widgets/goal_question.dart';

/// Everything the body page asks.
class BodyQuestions extends StatelessWidget {
  const new({required this.answers, super.key});

  final BodyAnswers answers;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap22,
      children: [
        RiseIn(order: 1, child: _sex(texts)),
        RiseIn(order: 2, child: _Numbers(answers: answers)),
        RiseIn(order: 3, child: _activity(texts)),
        RiseIn(order: 4, child: _aim(texts)),
      ],
    );
  }

  Widget _sex(AppLocalizations texts) {
    return GoalQuestion(
      title: texts.bodySex,
      children: [
        Row(
          spacing: AppSpacing.gap8,
          children: [
            for (final sex in BodySex.values)
              Expanded(
                child: GoalChoice(
                  title: switch (sex) {
                    .female => texts.bodyFemale,
                    .male => texts.bodyMale,
                  },
                  isSelected: answers.sex == sex,
                  isCentered: true,
                  onTap: () => answers.sex = sex,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _activity(AppLocalizations texts) {
    return GoalQuestion(
      title: texts.bodyActivity,
      children: [
        for (final level in ActivityLevel.values)
          GoalChoice(
            title: switch (level) {
              .noSport => texts.activityNone,
              .someSport => texts.activitySome,
              .regularSport => texts.activityRegular,
              .dailySport => texts.activityDaily,
              .hardWork => texts.activityHard,
            },
            detail: switch (level) {
              .noSport => texts.activityNoneMore,
              .someSport => texts.activitySomeMore,
              .regularSport => null,
              .dailySport => null,
              .hardWork => texts.activityHardMore,
            },
            isSelected: answers.activity == level,
            onTap: () => answers.activity = level,
          ),
      ],
    );
  }

  Widget _aim(AppLocalizations texts) {
    return GoalQuestion(
      title: texts.bodyAim,
      children: [
        for (final aim in WeightAim.values)
          GoalChoice(
            title: switch (aim) {
              .lose => texts.aimLose,
              .keep => texts.aimKeep,
              .gain => texts.aimGain,
            },
            detail: switch (aim) {
              .lose => texts.aimLoseMore(GoalCalculator.deficit),
              .keep => texts.aimKeepMore,
              .gain => texts.aimGainMore(GoalCalculator.surplus),
            },
            isSelected: answers.aim == aim,
            onTap: () => answers.aim = aim,
          ),
      ],
    );
  }
}

class _Numbers extends StatelessWidget {
  const new({required this.answers});

  final BodyAnswers answers;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      spacing: AppSpacing.gap8,
      children: [
        BodyNumberRow(
          name: texts.bodyAge,
          unit: texts.bodyYears,
          hint: '30',
          controller: answers.age,
        ),
        BodyNumberRow(
          name: texts.bodyHeight,
          unit: texts.bodyCm,
          hint: '170',
          controller: answers.height,
        ),
        BodyNumberRow(
          name: texts.bodyWeight,
          unit: texts.bodyKg,
          hint: '70',
          controller: answers.weight,
          allowsDecimals: true,
          isLast: true,
        ),
      ],
    );
  }
}
