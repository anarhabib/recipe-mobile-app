import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/utils/link_opener.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/features/profile/presentation/providers/dish_credits.dart';
import 'package:mise/features/profile/presentation/widgets/credit_list.dart';
import 'package:mise/features/profile/presentation/widgets/credits_error.dart';
import 'package:mise/features/profile/presentation/widgets/credits_header.dart';
import 'package:mise/features/profile/presentation/widgets/credits_loading.dart';
import 'package:mise/features/profile/presentation/widgets/profile_layout.dart';
import 'package:mise/features/profile/presentation/widgets/profile_rise.dart';

/// Who took each dish photo, with links to the original and the license. The
/// CC BY-SA licenses require it.
class PhotoCreditsScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final credits = ref.watch(dishCreditsProvider);

    return LightPage(
      side: ProfileLayout.cardSide,
      children: [
        ProfileRise(child: CreditsHeader(onBack: () => _goBack(context))),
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
