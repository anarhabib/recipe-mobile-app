import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/errors/account_problem.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/light_page.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/profile/data/account_store.dart';
import 'package:nush/features/profile/domain/services/handle_rules.dart';
import 'package:nush/features/profile/presentation/back_to_profile.dart';
import 'package:nush/features/profile/presentation/widgets/account_button.dart';
import 'package:nush/features/profile/presentation/widgets/account_field.dart';
import 'package:nush/features/profile/presentation/widgets/account_header.dart';
import 'package:nush/features/profile/presentation/widgets/account_problem_note.dart';

/// Opens once after the first sign-in: the user picks their unique `@name`.
class PickHandleScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<PickHandleScreen> createState() => _PickHandleScreenState();
}

class _PickHandleScreenState extends ConsumerState<PickHandleScreen> {
  final _name = TextEditingController();
  AccountProblem? _problem;
  var _isBusy = false;

  Future<void> _save() async {
    final handle = _name.text;
    if (_isBusy) return;
    if (!HandleRules.isValid(handle)) {
      return setState(() => _problem = .badHandle);
    }

    setState(() {
      _isBusy = true;
      _problem = null;
    });
    final result = await ref
        .read(accountStoreProvider.notifier)
        .pickHandle(handle);
    if (!mounted) return;

    switch (result) {
      case Ok(:final value):
        _finish(value.handle ?? handle);
      case Err(:final failure):
        setState(() {
          _isBusy = false;
          _problem = AccountProblem.of(failure);
        });
    }
  }

  void _finish(String handle) {
    AppToast.show(
      context,
      title: '@$handle',
      message: AppLocalizations.of(context).handleSavedMore,
    );
    backToProfile(context);
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final problem = _problem;

    return LightPage(
      onBack: () => backToProfile(context),
      children: [
        RiseIn(
          child: AccountHeader(
            title: texts.handleTitle,
            text: texts.handleIntro,
          ),
        ),
        RiseIn(
          order: 1,
          child: AccountField(
            controller: _name,
            hint: texts.handleHint,
            inputFormatters: const [TextInputFormatter.withFunction(_clean)],
            onSubmitted: _save,
            before: const Text('@', style: AppTypography.body),
          ),
        ),
        if (problem != null) AccountProblemNote(problem: problem),
        RiseIn(
          key: const ValueKey('save'),
          order: 2,
          child: AccountButton(
            label: texts.handleSave,
            isBusy: _isBusy,
            onTap: _save,
          ),
        ),
      ],
    );
  }

  /// Leaves letters out that a name can't have, and keeps the cursor where
  /// the user types.
  static TextEditingValue _clean(
    TextEditingValue before,
    TextEditingValue typed,
  ) {
    final text = HandleRules.clean(typed.text);
    if (text == typed.text) return typed;

    final cursor = typed.selection.end.clamp(0, typed.text.length);
    final left = HandleRules.clean(typed.text.substring(0, cursor));

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: left.length),
    );
  }
}
