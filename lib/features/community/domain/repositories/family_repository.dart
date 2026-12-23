import 'package:nush/core/errors/result.dart';
import 'package:nush/features/community/domain/entities/family.dart';
import 'package:nush/features/community/domain/entities/family_invite.dart';

/// The user's family. Everything needs an account with a picked `@name`.
abstract interface class FamilyRepository {
  /// Null while the user is in no family.
  Future<Result<Family?>> myFamily();

  /// Starts a family, and the user is its owner. Gives `BadWordsFailure`
  /// for a [name] with a word that isn't allowed.
  Future<Result<void>> create(String name);

  /// The code others join with, for a week from now. Only the owner gets
  /// one.
  Future<Result<String>> inviteCode();

  /// The family behind [code]. Gives `NotFoundFailure` for one that is
  /// wrong or too old.
  Future<Result<FamilyInvite>> invite(String code);

  Future<Result<void>> join(String code);

  /// The user's family recipes are private again. When the owner leaves,
  /// the member who is there the longest takes over.
  Future<Result<void>> leave();

  /// Only the owner can. The old code stops working.
  Future<Result<void>> remove(String userId);
}
