import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Where the screen folds, so nothing important lies on the crease.
abstract final class ScreenFold {
  /// The open iPhone Duo, and its crease from top to bottom. Flutter doesn't
  /// report it on iOS yet (flutter/flutter#192515).
  static const _duo = Size(951, 669);
  static const _duoCrease = Rect.fromLTRB(455, 0, 495, 669);

  /// The crease from top to bottom, like in a book. It may be 0 px wide.
  static Rect? vertical(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    for (final feature in _creases(context)) {
      if (feature.bounds.height >= size.height) return feature.bounds;
    }

    final isDuo = defaultTargetPlatform == .iOS && size == _duo;

    return isDuo ? _duoCrease : null;
  }

  /// The crease from left to right while the phone stands half folded, like
  /// a small laptop. Null when it is flat.
  static Rect? tabletop(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    for (final feature in _creases(context)) {
      final isAcross = feature.bounds.width >= size.width;
      if (isAcross && feature.state == .postureHalfOpened) {
        return feature.bounds;
      }
    }

    return null;
  }

  static Iterable<DisplayFeature> _creases(BuildContext context) {
    return MediaQuery.displayFeaturesOf(context)
        .where((feature) => feature.type == .fold || feature.type == .hinge);
  }
}
