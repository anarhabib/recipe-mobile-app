import 'package:app_links/app_links.dart';
import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'incoming_links.g.dart';

/// The links that open the app: first the one that started it, if any, then
/// every one that comes while it is open.
typedef IncomingLinks = Stream<Uri> Function();

/// Where the app gets its links from. A provider, so tests can send one
/// without a real phone.
@riverpod
IncomingLinks incomingLinks(Ref ref) => _linksOfPhone;

/// Supabase listens too, and before us, so it alone hears of the first link.
/// That is why we ask for it.
Stream<Uri> _linksOfPhone() async* {
  final links = AppLinks();

  try {
    final first = await links.getInitialLink();
    if (first != null) yield first;
  } on PlatformException catch (error) {
    Logger('incomingLinks').warning('Could not read the first link', error);
  }

  yield* links.uriLinkStream;
}
