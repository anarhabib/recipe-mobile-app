import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/utils/link_opener.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/light_page.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/profile/presentation/providers/dish_credits.dart';
import 'package:nush/features/profile/presentation/widgets/credit_list.dart';
import 'package:nush/features/profile/presentation/widgets/credits_error.dart';
import 'package:nush/features/profile/presentation/widgets/credits_header.dart';
import 'package:nush/features/profile/presentation/widgets/credits_loading.dart';
import 'package:nush/features/profile/presentation/widgets/profile_layout.dart';

/// Who took each dish photo, with links to the original and the license. The
/// CC BY-SA licenses require it.
class PhotoCreditsScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final credits = ref.watch(dishCreditsProvider);

    return LightPage(
      onBack: () => _goBack(context),
      side: ProfileLayout.cardSide,
      children: [
        const RiseIn(child: CreditsHeader()),
        credits.when(
          data: (dishes) => CreditList(
            dishes: dishes,
            languageCode: ref.watch(appLocaleProvider).languageCode,
            onLinkTap: (link) => _open(context, ref, link),
          ),
          loading: () => const CreditsLoading(),
          error: (_, _) =>
              CreditsError(onRetry: () => ref.invalidate(dishCreditsProvider)),
        ),
      ],
    );
  }

  // Opened from a link there is nothing to go back to, so Profile opens.
  void _goBack(BuildContext context) {
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.profile.name);
  }

  Future<void> _open(BuildContext context, WidgetRef ref, Uri link) async {
    final isOpen = await ref.read(linkOpenerProvider)(link);
    if (isOpen || !context.mounted) return;

    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.linkOpenError,
      message: texts.linkOpenErrorMore,
    );
  }
}
