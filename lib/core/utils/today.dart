import 'package:nush/core/utils/clock.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'today.g.dart';

/// Today's date at midnight. Screens read it here instead of calling
/// `DateTime.now()`, so tests can pick the day.
///
/// The app reads the clock again whenever it comes back to the front (see
/// `App`), so a new day is noticed.
@riverpod
DateTime today(Ref ref) {
  final now = ref.watch(clockProvider)();

  return DateTime(now.year, now.month, now.day);
}
