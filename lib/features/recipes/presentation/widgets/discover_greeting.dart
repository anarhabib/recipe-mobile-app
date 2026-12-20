import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/features/profile/data/account_store.dart';

/// "Salam, **Anar!**" for a signed-in user, and "Salam!" for everyone else.
///
/// Signing in and out swaps one for the other.
class DiscoverGreeting extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final name = ref.watch(
      accountStoreProvider.select((account) => account.firstName),
    );

    return BlurSwap(
      alignment: .centerLeft,
      child: name == null
          ? Text(texts.discoverGreeting, style: AppTypography.greetingBold)
          : Text.rich(
              key: ValueKey(name),
              TextSpan(
                text: '${texts.discoverGreetingTo} ',
                style: AppTypography.greetingLight,
                children: [
                  TextSpan(text: '$name!', style: AppTypography.greetingBold),
                ],
              ),
              maxLines: 1,
              overflow: .ellipsis,
            ),
    );
  }
}
