/// The settings the app is started with:
/// `flutter run --dart-define-from-file=env/dev.json`.
///
/// They are built into the app, so `const` is needed here: the values are
/// read while the app is compiled, not while it runs.
abstract final class Env {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');

  /// Says which project the app talks to. It is made to be public: the
  /// database's own rules decide what it may read.
  static const supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );

  /// Throws when the app was started without the settings, and says how to
  /// start it.
  static void check() {
    if (supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty) return;

    throw StateError(
      'The Supabase settings are missing. Start the app with '
      '"flutter run --dart-define-from-file=env/dev.json".',
    );
  }
}
