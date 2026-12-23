import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/flags/feature_flags.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/links/nush_site.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/utils/text_sharer.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/features/community/data/repositories/family_repository_provider.dart';
import 'package:mise/features/community/presentation/say_community_failed.dart';
import 'package:mise/features/profile/presentation/widgets/account_button.dart';

/// Sends the invite code with the phone's share sheet. Only for the owner.
class FamilyInviteButton extends ConsumerStatefulWidget {
  const new({required this.familyName, super.key});

  final String familyName;

  @override
  ConsumerState<FamilyInviteButton> createState() => _FamilyInviteButtonState();
}

class _FamilyInviteButtonState extends ConsumerState<FamilyInviteButton> {
  var _isBusy = false;

  Future<void> _invite() async {
    setState(() => _isBusy = true);
    final result = await ref.read(familyRepositoryProvider).inviteCode();
    if (!mounted) return;

    setState(() => _isBusy = false);
    switch (result) {
      case Ok(:final value):
        await _share(value);
      case Err():
        sayCommunityFailed(context);
    }
  }

  Future<void> _share(String code) async {
    final texts = AppLocalizations.of(context);
    final share = ref.read(textSharerProvider);

    final words = texts.familyInviteText(widget.familyName, code);
    final hasSite = ref.read(featureFlagsProvider).isOn(Feature.webLinks);

    final isOpen = await share(
      hasSite ? '$words\n${NushSite.family(code)}' : words,
      origin: _place,
    );
    if (isOpen || !mounted) return;

    AppToast.show(
      context,
      title: texts.shareListError,
      message: texts.shareListErrorMore,
    );
  }

  /// Where the button is on the screen. An iPad points the share sheet at
  /// it.
  Rect? get _place {
    final box = context.findRenderObject();
    if (box is! RenderBox) return null;

    return box.localToGlobal(Offset.zero) & box.size;
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap8,
      children: [
        AccountButton(
          label: texts.familyInvite,
          isBusy: _isBusy,
          onTap: () => unawaited(_invite()),
        ),
        Text(
          texts.familyInviteNote,
          textAlign: .center,
          style: AppTypography.caption.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
