import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/food_ai_problem.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/food_ai/data/plate_asker.dart';
import 'package:nush/features/food_ai/domain/entities/plate_answer.dart';
import 'package:nush/features/food_ai/presentation/food_ai_texts.dart';
import 'package:nush/features/food_ai/presentation/widgets/ai_looking.dart';
import 'package:nush/features/food_ai/presentation/widgets/fix_note_field.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';

/// Where the user writes what the AI got wrong. Gives the new answer.
Future<PlateAnswer?> showFixResultSheet(
  BuildContext context, {
  required Uint8List photo,
  required List<OwnMealLine> lines,
}) {
  return showLightSheet<PlateAnswer>(
    context,
    FixResultSheet(photo: photo, lines: lines),
  );
}

class FixResultSheet extends ConsumerStatefulWidget {
  const new({required this.photo, required this.lines, super.key});

  final Uint8List photo;
  final List<OwnMealLine> lines;

  @override
  ConsumerState<FixResultSheet> createState() => _FixResultSheetState();
}

class _FixResultSheetState extends ConsumerState<FixResultSheet> {
  final _note = TextEditingController();
  var _isAsking = false;
  FoodAiProblem? _problem;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final note = _note.text.trim();
    if (note.isEmpty) return;

    setState(() {
      _isAsking = true;
      _problem = null;
    });
    final result = await ref
        .read(plateAskerProvider)
        .fix(
          widget.photo,
          note: note,
          lines: widget.lines,
          languageCode: ref.read(appLocaleProvider).languageCode,
        );
    if (!mounted) return;

    switch (result) {
      case Ok(:final value):
        Navigator.of(context).pop(value);
      case Err(:final failure):
        setState(() {
          _isAsking = false;
          _problem = failure is FoodAiFailure ? failure.problem : .offline;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    // Kept while the sheet is open, because the answer needs it.
    ref.watch(plateAskerProvider);

    return SingleChildScrollView(
      padding: .fromLTRB(
        AppSpacing.gap18,
        AppSpacing.gap18,
        AppSpacing.gap18,
        AppSpacing.gap18 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap14,
        children: [
          Text(texts.fixResultTitle, style: AppTypography.h2),
          FixNoteField(controller: _note),
          if (_problem case final problem?)
            Text(
              FoodAiTexts.text(texts, problem),
              style: AppTypography.caption,
            ),
          if (_isAsking)
            AiLooking(text: texts.fixResultLooking)
          else
            WideButton(
              label: texts.fixResultSend,
              onTap: () => unawaited(_send()),
            ),
        ],
      ),
    );
  }
}
