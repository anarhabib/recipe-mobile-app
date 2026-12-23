import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/community/data/family_actions.dart';
import 'package:nush/features/community/domain/services/family_rules.dart';
import 'package:nush/features/community/presentation/say_community_failed.dart';
import 'package:nush/features/community/presentation/widgets/field_problem.dart';
import 'package:nush/features/community/presentation/widgets/profile_text_field.dart';
import 'package:nush/features/profile/presentation/widgets/account_button.dart';

/// Gives a new family its name and starts it.
class FamilyNameForm extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<FamilyNameForm> createState() => _FamilyNameFormState();
}

class _FamilyNameFormState extends ConsumerState<FamilyNameForm> {
  final _name = TextEditingController();
  var _isBusy = false;
  String? _problem;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    final texts = AppLocalizations.of(context);
    final name = _name.text.trim();
    if (name.isEmpty) {
      return setState(() => _problem = texts.familyNameMissing);
    }

    setState(() {
      _isBusy = true;
      _problem = null;
    });
    final result = await ref.read(familyActionsProvider).create(name);
    if (!mounted) return;

    final hasBadWords =
        result is Err<void> && result.failure is BadWordsFailure;
    setState(() {
      _isBusy = false;
      if (hasBadWords) _problem = texts.profileBadWords;
    });
    if (result is! Ok && !hasBadWords) sayCommunityFailed(context);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final problem = _problem;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap12,
      children: [
        ProfileTextField(
          controller: _name,
          label: texts.familyName,
          hint: texts.familyNameHint,
          maxLength: FamilyRules.maxNameLength,
        ),
        if (problem != null) FieldProblem(text: problem),
        AccountButton(
          label: texts.familyCreate,
          isBusy: _isBusy,
          onTap: () => unawaited(_create()),
        ),
      ],
    );
  }
}
