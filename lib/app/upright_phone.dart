import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:mise/core/layout/app_layout.dart';

/// Keeps an Android phone upright, and lets a tablet or an open foldable
/// turn. It looks again when the phone is folded or unfolded.
///
/// iPhones do this in `ios/Runner/Info.plist`: a lock set while the app runs
/// would turn the inner screen of an iPhone Duo on its side.
class UprightPhone extends StatefulWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  State<UprightPhone> createState() => _UprightPhoneState();
}

class _UprightPhoneState extends State<UprightPhone>
    with WidgetsBindingObserver {
  bool? _isPhone;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _update();
  }

  @override
  void didChangeMetrics() => _update();

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _update() {
    if (defaultTargetPlatform != .android) return;

    // The whole screen, not the app's window: next to another app a tablet
    // is still a tablet.
    final display = View.of(context).display;
    if (display.size.isEmpty) return;

    final side = display.size.shortestSide / display.devicePixelRatio;
    final isPhone = side < AppLayout.mediumFrom;
    if (isPhone == _isPhone) return;

    _isPhone = isPhone;
    // An empty list allows every orientation.
    unawaited(
      SystemChrome.setPreferredOrientations([
        if (isPhone) DeviceOrientation.portraitUp,
      ]),
    );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
