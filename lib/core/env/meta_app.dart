/// The app's Facebook App ID from Meta for Developers. Instagram needs it to
/// take a story from another app (since 2023).
///
/// It is public, so it lives here and not in `env/`. Empty until Anar makes
/// the app at developers.facebook.com: until then "Instagram Story" opens
/// the phone's share sheet instead.
abstract final class MetaApp {
  static const id = '';
}
