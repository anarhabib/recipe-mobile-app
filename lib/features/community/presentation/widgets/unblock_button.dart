import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/community/data/community_actions.dart';
import 'package:nush/features/community/domain/entities/person.dart';
import 'package:nush/features/community/presentation/say_community_failed.dart';

/// Takes back the block of [person].
class UnblockButton extends ConsumerWidget {
  const new({required this.person, super.key});

  final Person person;

  Future<void> _unblock(BuildContext context, WidgetRef ref) async {
    final isDone = await ref.read(communityActionsProvider).unblock(person.id);
    if (!isDone && context.mounted) sayCommunityFailed(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Pressable(
      onTap: () => unawaited(_unblock(context, ref)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            AppLocalizations.of(context).authorUnblock,
            style: AppTypography.captionStrong,
          ),
        ),
      ),
    );
  }
}
