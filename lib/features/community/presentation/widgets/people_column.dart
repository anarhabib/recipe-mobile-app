import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/empty_note.dart';
import 'package:mise/core/widgets/ink_pill_button.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/community/domain/entities/person.dart';
import 'package:mise/features/community/presentation/widgets/person_row.dart';

/// People under each other, or a note while there are none.
class PeopleColumn extends StatelessWidget {
  const new({
    required this.people,
    required this.emptyText,
    required this.actionOf,
    required this.onRetry,
    this.emptyIcon = Icons.group_outlined,
    this.opensProfiles = true,
    super.key,
  });

  final AsyncValue<List<Person>> people;
  final String emptyText;
  final IconData emptyIcon;

  /// The button in a person's row.
  final Widget Function(Person person) actionOf;
  final VoidCallback onRetry;
  final bool opensProfiles;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    // What was there stays while the list is asked for again.
    final shown = people.value;
    if (shown == null) {
      return people.hasError
          ? _Failed(text: texts.friendsLoadFailed, onRetry: onRetry)
          : const SizedBox.shrink();
    }
    if (shown.isEmpty) {
      return RiseIn(
        child: EmptyNote(icon: emptyIcon, text: emptyText),
      );
    }

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap10,
      children: [
        for (final (index, person) in shown.indexed)
          RiseIn(
            key: ValueKey(person.id),
            order: index,
            child: PersonRow(
              person: person,
              action: actionOf(person),
              opensProfile: opensProfiles,
            ),
          ),
      ],
    );
  }
}

class _Failed extends StatelessWidget {
  const new({required this.text, required this.onRetry});

  final String text;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return RiseIn(
      child: Column(
        crossAxisAlignment: .start,
        spacing: AppSpacing.gap18,
        children: [
          Text(text, style: AppTypography.body),
          InkPillButton(
            label: AppLocalizations.of(context).retry,
            onTap: onRetry,
          ),
        ],
      ),
    );
  }
}
