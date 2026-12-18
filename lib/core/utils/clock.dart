import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'clock.g.dart';

/// Gives the date and time at the moment it is called.
typedef Clock = DateTime Function();

/// The phone's clock. It is a provider so tests can set the time.
@Riverpod(keepAlive: true)
Clock clock(Ref ref) => DateTime.now;
