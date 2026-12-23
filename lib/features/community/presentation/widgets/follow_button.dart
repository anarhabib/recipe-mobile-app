import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/community/data/community_actions.dart';
import 'package:mise/features/community/domain/entities/person.dart';
import 'package:mise/features/community/presentation/say_community_failed.dart';
import 'package:mise/features/community/presentation/widgets/community_layout.dart';

/// Follows [person], or stops it. It changes at once and goes back when the
/// server couldn't be reached.
class FollowButton extends ConsumerStatefulWidget {
  const new({required this.person, this.isWide = false, super.key});

  final Person person;

  /// The main button of a profile, or a small one in a list.
  final bool isWide;

  @override
  ConsumerState<FollowButton> createState() => _FollowButtonState();
}

class _FollowButtonState extends ConsumerState<FollowButton> {
  /// What the last tap asked for, until the server's own answer is there.
  bool? _asked;
  var _isBusy = false;

  bool get _isFollowing => _asked ?? widget.person.isFollowing;

  @override
  void didUpdateWidget(FollowButton old) {
    super.didUpdateWidget(old);
    if (old.person != widget.person && !_isBusy) _asked = null;
  }

  Future<void> _toggle() async {
    if (_isBusy) return;

    final wants = !_isFollowing;
    setState(() {
      _asked = wants;
      _isBusy = true;
    });
    final actions = ref.read(communityActionsProvider);
    final id = widget.person.id;
    final isDone = await (wants ? actions.follow(id) : actions.unfollow(id));
    if (!mounted) return;

    setState(() {
      _isBusy = false;
      if (!isDone) _asked = null;
    });
    if (!isDone) sayCommunityFailed(context);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final isFollowing = _isFollowing;

    return Pressable(
      onTap: () => unawaited(_toggle()),
      semanticLabel: texts.followLabel(widget.person.title),
      toggled: isFollowing,
      child: ExcludeSemantics(
        child: _Face(
          label: isFollowing ? texts.following : texts.follow,
          isInk: !isFollowing,
          isWide: widget.isWide,
        ),
      ),
    );
  }
}

/// Ink to follow, glass once the user does.
class _Face extends StatelessWidget {
  const new({required this.label, required this.isInk, required this.isWide});

  final String label;
  final bool isInk;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final style = isWide ? AppTypography.button : AppTypography.captionStrong;
    final surface = GlassSurface(
      borderRadius: AppRadii.pill,
      fill: isInk
          ? colors.inverseSurface
          : colors.surface.withValues(alpha: AppGlass.meshCardFill),
      blurred: false,
      child: Container(
        constraints: BoxConstraints(
          minHeight: isWide
              ? AppSpacing.ctaHeight
              : CommunityLayout.smallButton,
        ),
        padding: const .symmetric(horizontal: CommunityLayout.smallButtonSide),
        child: Center(
          widthFactor: isWide ? null : 1,
          heightFactor: 1,
          child: BlurSwap(
            child: Text(
              label,
              key: ValueKey(label),
              style: style.copyWith(
                color: isInk ? colors.onInverseSurface : colors.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
    if (isWide) return surface;

    // Small to look at, and still easy to tap.
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
      child: Center(widthFactor: 1, heightFactor: 1, child: surface),
    );
  }
}
