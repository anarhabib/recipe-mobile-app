import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/light_sheet.dart';
import 'package:mise/core/widgets/section_title.dart';
import 'package:mise/core/widgets/sheet_grab.dart';
import 'package:mise/features/community/data/community_actions.dart';
import 'package:mise/features/community/domain/entities/author_profile.dart';
import 'package:mise/features/community/domain/services/profile_rules.dart';
import 'package:mise/features/community/presentation/say_community_failed.dart';
import 'package:mise/features/community/presentation/widgets/profile_text_field.dart';
import 'package:mise/features/profile/presentation/widgets/account_button.dart';

/// Where the user changes the name and the few words on their [profile].
Future<void> showEditProfile(BuildContext context, AuthorProfile profile) {
  return showLightSheet<void>(context, EditProfileSheet(profile: profile));
}

class EditProfileSheet extends ConsumerStatefulWidget {
  const new({required this.profile, super.key});

  final AuthorProfile profile;

  @override
  ConsumerState<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends ConsumerState<EditProfileSheet> {
  late final _name = TextEditingController(text: widget.profile.displayName);
  late final _bio = TextEditingController(text: widget.profile.bio);
  var _isSaving = false;
  var _hasBadWords = false;

  @override
  void dispose() {
    _name.dispose();
    _bio.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _isSaving = true);
    final result = await ref
        .read(communityActionsProvider)
        .saveProfile(displayName: _name.text.trim(), bio: _bio.text.trim());
    if (!mounted) return;
    if (result is Ok) return Navigator.of(context).pop();

    final hasBadWords =
        result is Err<void> && result.failure is BadWordsFailure;
    setState(() {
      _isSaving = false;
      _hasBadWords = hasBadWords;
    });
    if (!hasBadWords) sayCommunityFailed(context);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    // The sheet stays above the keyboard.
    final bottom =
        MediaQuery.paddingOf(context).bottom +
        MediaQuery.viewInsetsOf(context).bottom;

    return SingleChildScrollView(
      padding: .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.gap10,
        AppSpacing.screenSide,
        AppSpacing.gap22 + bottom,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: .min,
        spacing: AppSpacing.gap14,
        children: [
          const SheetGrab(),
          SectionTitle(texts.profileEdit),
          ProfileTextField(
            controller: _name,
            label: texts.profileName,
            hint: texts.profileNameHint,
            maxLength: ProfileRules.maxNameLength,
          ),
          ProfileTextField(
            controller: _bio,
            label: texts.profileBio,
            hint: texts.profileBioHint,
            maxLength: ProfileRules.maxBioLength,
            maxLines: ProfileTextField.bioLines,
          ),
          Semantics(
            liveRegion: _hasBadWords,
            child: Text(
              _hasBadWords ? texts.profileBadWords : texts.profilePublicNote,
              style: AppTypography.caption.copyWith(
                color: _hasBadWords ? colors.error : colors.onSurfaceVariant,
              ),
            ),
          ),
          AccountButton(
            label: texts.profileSave,
            isBusy: _isSaving,
            onTap: () => unawaited(_save()),
          ),
        ],
      ),
    );
  }
}
