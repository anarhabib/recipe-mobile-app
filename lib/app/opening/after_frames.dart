import 'package:flutter/widgets.dart';

/// Calls [action] once [count] frames have been drawn.
void afterFrames(int count, VoidCallback action) {
  if (count == 0) return action();

  WidgetsBinding.instance
    ..addPostFrameCallback((_) => afterFrames(count - 1, action))
    ..scheduleFrame();
}
