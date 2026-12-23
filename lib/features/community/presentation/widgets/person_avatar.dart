import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/capitalize_first.dart';
import 'package:mise/features/community/domain/entities/person.dart';
import 'package:mise/features/profile/domain/services/avatar_url.dart';
import 'package:mise/features/profile/presentation/widgets/user_avatar.dart';

/// Another user's round photo, or the first letter of their name.
class PersonAvatar extends StatelessWidget {
  const new({required this.person, required this.size, super.key});

  final Person person;
  final double size;

  @override
  Widget build(BuildContext context) {
    final photo = person.photo;
    final name = person.displayName ?? person.handle;

    return UserAvatar(
      photoUrl: photo == null ? null : AvatarUrl.of(person.id, photo),
      letter: capitalizeFirst(
        name.characters.firstOrNull ?? '',
        Localizations.localeOf(context).languageCode,
      ),
      size: size,
    );
  }
}
