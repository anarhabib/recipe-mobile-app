import 'package:nush/core/links/nush_site.dart';

/// Turns a link to the app into a path of the router.
abstract final class LinkPath {
  static const _scheme = 'nush';

  /// The first part of a link: whose value it takes, and the page it opens.
  static final Map<String, ({RegExp form, String page})> _pages = {
    'r': (form: RegExp(r'^[a-z0-9]+(-[a-z0-9]+)*$'), page: '/recipe'),
    'i': (form: RegExp(r'^[a-z][a-z0-9_]{2,19}$'), page: '/u'),
    'f': (form: RegExp(r'^[a-z0-9]{10}$'), page: '/family/join'),
  };

  /// The path for `nush://r/shah-plov` or the same page on our website.
  ///
  /// Null for every other link. Anyone can write one, so nothing is passed
  /// on that doesn't look exactly like ours.
  static String? of(Uri link) {
    final parts = switch (link) {
      Uri(scheme: _scheme) => [link.host, ...link.pathSegments],
      Uri(scheme: 'https', host: NushSite.host) => link.pathSegments,
      _ => const <String>[],
    };
    if (parts case [final kind, final value]) {
      final target = _pages[kind];
      if (target == null || !target.form.hasMatch(value)) return null;

      return '${target.page}/$value';
    }

    return null;
  }
}
