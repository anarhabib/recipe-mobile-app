import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/community/data/people.dart';
import 'package:nush/features/community/domain/entities/person.dart';
import 'package:nush/features/community/presentation/widgets/person_row.dart';
import 'package:nush/features/profile/data/account_store.dart';

/// The user themselves, as others see them. A tap opens their own public
/// profile.
class MyProfileRow extends ConsumerWidget {
  const new({required this.handle, super.key});

  final String handle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(authorProfileProvider(handle)).value;
    final userId = ref.watch(
      accountStoreProvider.select((account) => account.user?.id),
    );

    return Padding(
      padding: const .only(bottom: AppSpacing.gap14),
      child: PersonRow(
        // The @name is known at once, the rest comes from the server.
        person: profile?.person ?? Person(id: userId ?? '', handle: handle),
        detail: AppLocalizations.of(context).friendsMyProfile,
        action: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
