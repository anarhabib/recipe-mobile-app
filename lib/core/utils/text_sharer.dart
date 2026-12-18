import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:share_plus/share_plus.dart';

part 'text_sharer.g.dart';

/// Opens the phone's own share sheet with a text. [origin] is the button on
/// the screen, because an iPad points the sheet at it.
///
/// Gives false when the sheet couldn't open. Closing it without sharing is
/// not an error.
typedef TextSharer = Future<bool> Function(String text, {Rect? origin});

/// How the app shares texts. A provider, so tests can read the text without
/// a real phone.
@riverpod
TextSharer textSharer(Ref ref) => _openShareSheet;

Future<bool> _openShareSheet(String text, {Rect? origin}) async {
  try {
    await SharePlus.instance.share(
      ShareParams(text: text, sharePositionOrigin: origin),
    );

    return true;
  } on PlatformException catch (error) {
    Logger('textSharer').warning('Could not open the share sheet', error);

    return false;
  }
}
