import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/glass_icon_button.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/community/data/my_family.dart';
import 'package:mise/features/community/domain/entities/family.dart';
import 'package:mise/features/community/presentation/ask_about_family.dart';
import 'package:mise/features/community/presentation/say_community_failed.dart';
import 'package:mise/features/community/presentation/widgets/author_problem.dart';
import 'package:mise/features/community/presentation/widgets/family_page.dart';
import 'package:mise/features/community/presentation/widgets/family_start.dart';
import 'package:mise/features/community/presentation/widgets/need_account.dart';
import 'package:mise/features/profile/data/account_store.dart';

/// The user's family and the recipes only its members see. Without a family
/// it starts one, or joins one with a code. An invite link opens it with its
/// [code], and then it asks at once.
/// Design: `docs/DESIGN.md` §8, "Family".
class FamilyScreen extends ConsumerStatefulWidget {
  const new({this.code, super.key});

  final String? code;

  @override
  ConsumerState<FamilyScreen> createState() => _FamilyScreenState();
}

class _FamilyScreenState extends ConsumerState<FamilyScreen> {
  @override
  void initState() {
    super.initState();
    final code = widget.code;
    if (code == null) return;

    // A sheet can open only once the page is there.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => unawaited(_followLink(code)),
    );
  }

  Future<void> _followLink(String code) async {
    if (ref.read(accountStoreProvider).handle == null) return;

    final Family? family;
    try {
      family = await ref.read(myFamilyProvider.future);
    } on Failure {
      // The page says that it couldn't load.
      return;
    }
    if (!mounted) return;
    if (family == null) return await askToJoinFamily(context, ref, code);

    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.familyAlready,
      message: texts.familyAlreadyMore,
    );
  }

  Future<void> _leave() async {
    if (await askToLeaveFamily(context, ref) || !mounted) return;

    sayCommunityFailed(context);
  }

  @override
  Widget build(BuildContext context) {
    final hasHandle = ref.watch(
      accountStoreProvider.select((account) => account.handle != null),
    );
    final family = ref.watch(myFamilyProvider);

    return LightPage(
      // The cards stand side by side on a wide screen.
      maxWidth: double.infinity,
      onBack: () => context.canPop()
          ? context.pop()
          : context.goNamed(AppRoute.profile.name),
      trailing: family.value == null
          ? null
          : GlassIconButton(
              icon: Icons.logout_rounded,
              semanticLabel: AppLocalizations.of(context).familyLeave,
              onTap: () => unawaited(_leave()),
            ),
      children: [
        if (!hasHandle)
          RiseIn(
            child: NeedAccount(
              text: AppLocalizations.of(context).familyNeedAccount,
            ),
          )
        else
          ...switch (family) {
            // What was there stays while it is asked for again.
            AsyncValue(value: final family?) => [FamilyPage(family: family)],
            AsyncValue(hasValue: true) => const [FamilyStart()],
            AsyncValue(hasError: true) => [
              AuthorProblem(
                isNotFound: false,
                onRetry: () => ref.invalidate(myFamilyProvider),
              ),
            ],
            _ => const <Widget>[],
          },
      ],
    );
  }
}
