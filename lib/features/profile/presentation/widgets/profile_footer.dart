import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/flags/feature_flags.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/links/nush_site.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/utils/link_opener.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/features/profile/presentation/widgets/photo_credits_link.dart';
import 'package:mise/features/profile/presentation/widgets/quiet_link.dart';

/// The small links at the bottom of Profile: the photo credits, and once the
/// website is online the privacy policy and the terms.
class ProfileFooter extends ConsumerWidget {
  const new({required this.onCredits, super.key});

  final VoidCallback onCredits;

  Future<void> _open(BuildContext context, WidgetRef ref, Uri page) async {
    final code = ref.read(appLocaleProvider).languageCode;
    final link = page.replace(queryParameters: {'l': code});
    final isOpen = await ref.read(linkOpenerProvider)(link);
    if (isOpen || !context.mounted) return;

    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.linkFailedTitle,
      message: texts.shareFailedText,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final isOnline = ref.watch(featureFlagsProvider).isOn(Feature.webLinks);

    return Wrap(
      spacing: AppSpacing.gap18,
      children: [
        PhotoCreditsLink(onTap: onCredits),
        if (isOnline) ...[
          QuietLink(
            label: texts.privacyPolicy,
            onTap: () => unawaited(_open(context, ref, NushSite.privacy)),
          ),
          QuietLink(
            label: texts.termsOfUse,
            onTap: () => unawaited(_open(context, ref, NushSite.terms)),
          ),
        ],
      ],
    );
  }
}
