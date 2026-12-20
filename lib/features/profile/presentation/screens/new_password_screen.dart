import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mise/core/errors/account_problem.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/profile/data/account_store.dart';
import 'package:mise/features/profile/domain/services/sign_in_rules.dart';
import 'package:mise/features/profile/presentation/back_to_profile.dart';
import 'package:mise/features/profile/presentation/widgets/account_button.dart';
import 'package:mise/features/profile/presentation/widgets/account_header.dart';
import 'package:mise/features/profile/presentation/widgets/account_problem_note.dart';
import 'package:mise/features/profile/presentation/widgets/password_field.dart';

/// Opens after the link in the "forgot password" email. Once the password
/// is saved, the app closes the page (`accountSteps`).
class NewPasswordScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends ConsumerState<NewPasswordScreen> {
  final _password = TextEditingController();
  AccountProblem? _problem;
  var _isBusy = false;

  Future<void> _save() async {
    final password = _password.text;
    if (_isBusy) return;
    if (!SignInRules.isLongEnough(password)) {
      return setState(() => _problem = .shortPassword);
    }

    setState(() {
      _isBusy = true;
      _problem = null;
    });
    final result = await ref
        .read(accountStoreProvider.notifier)
        .changePassword(password);
    if (!mounted) return;

    if (result case Err(:final failure)) {
      setState(() {
        _isBusy = false;
        _problem = AccountProblem.of(failure);
      });
    }
  }

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final problem = _problem;

    return LightPage(
      onBack: () => backToProfile(context),
      children: [
        RiseIn(child: AccountHeader(title: texts.newPasswordTitle)),
        RiseIn(
          order: 1,
          child: PasswordField(
            controller: _password,
            isNew: true,
            onSubmitted: _save,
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
}
