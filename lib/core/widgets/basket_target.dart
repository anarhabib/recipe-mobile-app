import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'basket_target.g.dart';

/// Marks the basket icon in the nav, so `FlyToTarget` knows where a dot
/// added to the basket should land.
///
/// It lives in `core/` because the nav (in `app/`) attaches it and screens
/// in `features/` read it, and features never import `app/router`.
@Riverpod(keepAlive: true)
GlobalKey basketTarget(Ref ref) => GlobalKey(debugLabel: 'basket target');
