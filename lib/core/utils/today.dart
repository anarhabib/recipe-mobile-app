import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'today.g.dart';

/// Today's date at midnight. Screens read it here instead of calling
/// `DateTime.now()`, so tests can pick the day.
@riverpod
DateTime today(Ref ref) {
  final now = DateTime.now();

  return DateTime(now.year, now.month, now.day);
}
