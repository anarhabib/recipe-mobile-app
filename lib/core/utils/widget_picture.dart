import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Takes a PNG picture of the `RepaintBoundary` under [key], at its own
/// size times [pixelRatio]. How it is shown on screen, such as scaled down
/// in a preview, doesn't change the picture.
///
/// Gives null when the boundary isn't on the screen.
Future<Uint8List?> widgetPicture(
  GlobalKey key, {
  required double pixelRatio,
}) async {
  final boundary = key.currentContext?.findRenderObject();
  if (boundary is! RenderRepaintBoundary) return null;

  final image = await boundary.toImage(pixelRatio: pixelRatio);
  try {
    final data = await image.toByteData(format: ui.ImageByteFormat.png);

    return data?.buffer.asUint8List();
  } finally {
    image.dispose();
  }
}
