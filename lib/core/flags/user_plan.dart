import 'package:json_annotation/json_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_plan.g.dart';

/// What the user pays for. The names are the codes in the database.
@JsonEnum()
enum UserPlan { free, plus }

/// The plan of the user. Everyone is on the free one until accounts come:
/// task 4.4 reads it from the user's profile.
@Riverpod(keepAlive: true)
UserPlan currentPlan(Ref ref) => UserPlan.free;
