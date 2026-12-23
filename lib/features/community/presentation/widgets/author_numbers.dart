import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/community/domain/entities/author_profile.dart';
import 'package:mise/features/community/presentation/widgets/community_layout.dart';

/// How many recipes somebody shares, how many follow them, and how many
/// they follow.
class AuthorNumbers extends StatelessWidget {
  const new({required this.profile, super.key});

  final AuthorProfile profile;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final surface = Theme.of(context).colorScheme.surface;

    return GlassSurface(
      borderRadius: AppRadii.listCardLarge,
      fill: surface.withValues(alpha: AppGlass.meshCardFill),
      blurred: false,
      child: Padding(
        padding: const .all(CommunityLayout.numbersInset),
        child: Row(
          crossAxisAlignment: .start,
          children: [
            _Number(profile.recipeCount, texts.authorRecipes),
            _Number(profile.followerCount, texts.authorFollowers),
            _Number(profile.followingCount, texts.authorFollowing),
          ],
        ),
      ),
    );
  }
}

class _Number extends StatelessWidget {
  const new(this.count, this.label);

  final int count;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: MergeSemantics(
        child: Column(
          children: [
            Text('$count', style: AppTypography.h2),
            Text(
              label,
              textAlign: .center,
              style: AppTypography.caption.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
