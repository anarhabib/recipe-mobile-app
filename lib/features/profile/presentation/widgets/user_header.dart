import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/capitalize_first.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/profile/domain/entities/account_state.dart';
import 'package:nush/features/profile/presentation/widgets/avatar_button.dart';
import 'package:nush/features/profile/presentation/widgets/profile_layout.dart';
import 'package:nush/features/profile/presentation/widgets/user_avatar.dart';

/// Who is signed in, in the middle of Profile and of the account page: the
/// photo, the name and the `@name`. Without a full name, the `@name` is the
/// big one.
///
/// With [onPhoto], a tap on the photo changes it.
class UserHeader extends StatelessWidget {
  const new({
    required this.account,
    this.showsEmail = false,
    this.onPhoto,
    super.key,
  });

  final AccountState account;
  final bool showsEmail;
  final Future<void> Function()? onPhoto;

  @override
  Widget build(BuildContext context) {
    final handle = account.handle;
    final email = account.user?.email ?? '';
    final fullName = account.fullName;
    final nothing = AppLocalizations.of(context).account;
    final letter = (fullName ?? handle ?? nothing).characters.first;

    final onPhoto = this.onPhoto;
    final avatar = UserAvatar(
      photoUrl: account.photoUrl,
      letter: capitalizeFirst(
        letter,
        Localizations.localeOf(context).languageCode,
      ),
    );

    return Column(
      spacing: ProfileLayout.textGap,
      children: [
        if (onPhoto == null)
          avatar
        else
          AvatarButton(
            avatar: avatar,
            hasPhoto: account.photoUrl != null,
            onTap: onPhoto,
          ),
        const SizedBox(height: AppSpacing.gap6),
        Semantics(
          header: true,
          child: Text(
            fullName ?? (handle == null ? nothing : '@$handle'),
            style: AppTypography.h1,
            textAlign: .center,
            maxLines: 2,
            overflow: .ellipsis,
          ),
        ),
        // Ink, not muted: a strong glow is behind them.
        if (fullName != null && handle != null)
          Text('@$handle', style: AppTypography.label, textAlign: .center),
        if (showsEmail && email.isNotEmpty)
          Text(email, style: AppTypography.caption, textAlign: .center),
      ],
    );
  }
}
