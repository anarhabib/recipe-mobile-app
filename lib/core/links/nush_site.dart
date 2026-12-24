/// The addresses of our website. Its pages are made in `web/`.
///
/// Show a link only while `Feature.webLinks` is on: before that, the site
/// isn't online.
abstract final class NushSite {
  /// The same address is in `web/site.json`, and nowhere else in code. A
  /// test in `web/` fails when the two differ.
  static const host = 'nush-app-cag.pages.dev';

  static final Uri privacy = Uri.https(host, '/privacy');
  static final Uri terms = Uri.https(host, '/terms');

  /// The page of one of our own recipes. A recipe that a user wrote has none.
  static Uri recipe(String recipeId) => Uri.https(host, '/r/$recipeId');

  /// A user's personal link for inviting friends.
  static Uri invite(String handle) => Uri.https(host, '/i/$handle');

  /// An invitation to a family.
  static Uri family(String code) => Uri.https(host, '/f/$code');
}
