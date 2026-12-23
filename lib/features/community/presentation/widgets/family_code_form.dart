import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/ink_pill_button.dart';
import 'package:nush/core/widgets/section_title.dart';
import 'package:nush/features/community/domain/services/family_rules.dart';
import 'package:nush/features/community/presentation/ask_about_family.dart';
import 'package:nush/features/community/presentation/widgets/field_problem.dart';
import 'package:nush/features/community/presentation/widgets/profile_text_field.dart';

/// Joins a family with the code its owner sent. A whole invite link works
/// too.
class FamilyCodeForm extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<FamilyCodeForm> createState() => _FamilyCodeFormState();
}

class _FamilyCodeFormState extends ConsumerState<FamilyCodeForm> {
  /// Longer than a code: a pasted link must fit.
  static const _maxLength = 200;

  final _code = TextEditingController();
  var _isBusy = false;
  var _isWrong = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _join() async {
    if (_isBusy) return;

    final code = FamilyRules.codeIn(_code.text);
    setState(() => _isWrong = code == null);
    if (code == null) return;

    _isBusy = true;
    await askToJoinFamily(context, ref, code);
    _isBusy = false;
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap12,
      children: [
        SectionTitle(texts.familyCodeTitle),
        ProfileTextField(
          controller: _code,
          label: texts.familyCodeLabel,
          hint: texts.familyCodeHint,
          maxLength: _maxLength,
        ),
        if (_isWrong) FieldProblem(text: texts.familyCodeMissing),
        InkPillButton(label: texts.familyJoin, onTap: () => unawaited(_join())),
      ],
    );
  }
}
