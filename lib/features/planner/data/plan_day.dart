import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'plan_day.g.dart';

/// The coming day the user was planning in the Diary when they went to
/// Discover for a dish. The recipe's plan sheet starts on it. Null when
/// nobody is planning; it is not saved.
@Riverpod(keepAlive: true)
class PlanDay extends _$PlanDay {
  @override
  DateTime? build() => null;

  // A method, not a setter: it is called on the notifier from widgets.
  // ignore: use_setters_to_change_properties
  void set(DateTime? day) => state = day;
}
