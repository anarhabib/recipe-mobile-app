import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/content_width.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/community/domain/entities/family.dart';
import 'package:nush/features/community/presentation/widgets/family_invite_button.dart';
import 'package:nush/features/community/presentation/widgets/family_members.dart';
import 'package:nush/features/community/presentation/widgets/family_recipes_shown.dart';
import 'package:nush/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:nush/features/profile/data/account_store.dart';

/// The user's [family]: who is in it, inviting for the owner, and the
/// recipes.
class FamilyPage extends ConsumerWidget {
  const new({required this.family, super.key});

  final Family family;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(
      accountStoreProvider.select((account) => account.user?.id),
    );
    final isOwner = family.isOwnedBy(userId);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap18,
      children: [
        ContentWidth(
          child: Column(
            crossAxisAlignment: .stretch,
            spacing: AppSpacing.gap18,
            children: [
              RiseIn(
                child: TwoLineTitle(
                  light: AppLocalizations.of(context).familyOurs,
                  bold: family.name,
                ),
              ),
              RiseIn(
                order: 1,
                child: FamilyMembers(
                  members: family.members,
                  myId: userId,
                  canRemove: isOwner,
                ),
              ),
              if (isOwner)
                RiseIn(
                  order: 2,
                  child: FamilyInviteButton(familyName: family.name),
                ),
            ],
          ),
        ),
        const FamilyRecipesShown(),
      ],
    );
  }
}
