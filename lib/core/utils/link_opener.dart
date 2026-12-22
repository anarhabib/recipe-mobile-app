import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

part 'link_opener.g.dart';

/// Opens a web link outside the app. Gives false when that didn't work, such
/// as on a phone without a browser.
typedef LinkOpener = Future<bool> Function(Uri link);

/// How the app opens links. A provider, so tests can check the link without
/// a real browser.
@riverpod
LinkOpener linkOpener(Ref ref) => _openInBrowser;

Future<bool> _openInBrowser(Uri link) async {
  try {
    return await launchUrl(link, mode: LaunchMode.externalApplication);
  } on PlatformException catch (error) {
    // Without the rest: a link can hold the user's shopping list.
    Logger('linkOpener')
        .warning('Could not open ${link.scheme}://${link.host}', error);

    return false;
  }
}
