import 'package:nush/app/router/routes.dart';
import 'package:nush/features/profile/domain/entities/account_state.dart';

/// The pages to open above Profile after the account changed from [before]
/// to [now]. Empty means Profile itself, null means to stay where we are.
///
/// A link in an email or the browser can change the account while any page
/// is open, so the app decides this and not a page.
List<AppRoute>? accountSteps(AccountState? before, AccountState now) {
  if (now.hasExpiredLink && !(before?.hasExpiredLink ?? false)) {
    return const [AppRoute.signIn];
  }

  final neededPassword = before?.needsNewPassword ?? false;
  if (now.needsNewPassword) {
    return neededPassword ? null : const [AppRoute.newPassword];
  }

  // Saved as missing on the phone, it isn't asked for at every start.
  final askedForHandle = !neededPassword && (before?.needsHandle ?? false);
  if (now.needsHandle && !askedForHandle) return const [AppRoute.pickHandle];

  return neededPassword ? const [] : null;
}
