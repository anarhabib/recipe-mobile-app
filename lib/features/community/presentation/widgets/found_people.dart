import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/community/data/people.dart';
import 'package:mise/features/community/presentation/widgets/follow_button.dart';
import 'package:mise/features/community/presentation/widgets/people_column.dart';

/// The people whose name fits [query]. While the user types, it waits a
/// moment before it asks the server.
class FoundPeople extends ConsumerStatefulWidget {
  const new({required this.query, super.key});

  final String query;

  @override
  ConsumerState<FoundPeople> createState() => _FoundPeopleState();
}

class _FoundPeopleState extends ConsumerState<FoundPeople> {
  static const _wait = Duration(milliseconds: 300);

  late String _asked = widget.query;
  Timer? _timer;

  @override
  void didUpdateWidget(FoundPeople old) {
    super.didUpdateWidget(old);
    if (old.query == widget.query) return;

    _timer?.cancel();
    _timer = Timer(_wait, () => setState(() => _asked = widget.query));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = foundPeopleProvider(_asked);

    return PeopleColumn(
      people: ref.watch(provider),
      emptyText: AppLocalizations.of(context).friendsNobodyFound,
      emptyIcon: Icons.search_off_rounded,
      actionOf: (person) => FollowButton(person: person),
      onRetry: () => ref.invalidate(provider),
    );
  }
}
