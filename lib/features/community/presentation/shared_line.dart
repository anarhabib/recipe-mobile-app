import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/community/domain/entities/friend_recipe.dart';

/// Who shared a recipe and when, such as "@leyla · 2 hours ago".
abstract final class SharedLine {
  static String textOf(
    AppLocalizations texts,
    FriendRecipe post,
    DateTime now,
  ) {
    return texts.friendCardLine(
      post.handle,
      agoOf(texts, now.difference(post.sharedAt)),
    );
  }

  /// [age] in its biggest unit. A phone whose clock is behind the server's
  /// says "just now".
  static String agoOf(AppLocalizations texts, Duration age) {
    if (age.inDays > 0) return texts.sharedDays(age.inDays);
    if (age.inHours > 0) return texts.sharedHours(age.inHours);
    if (age.inMinutes > 0) return texts.sharedMinutes(age.inMinutes);

    return texts.sharedJustNow;
  }
}
