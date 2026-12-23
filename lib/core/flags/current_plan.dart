import 'package:nush/core/flags/user_plan.dart';
import 'package:nush/features/profile/data/account_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'current_plan.g.dart';

/// The plan in the user's profile. Free without an account.
@Riverpod(keepAlive: true)
UserPlan currentPlan(Ref ref) {
  return ref.watch(accountStoreProvider).plan;
}
