import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_version.g.dart';

/// The version of an app, such as 1.4.0.
class AppVersion {
  const new(this.major, this.minor, this.patch);

  /// Older than every real version. Features that ask for a version stay
  /// off.
  static const unknown = AppVersion(0, 0, 0);

  static final _pattern = RegExp(r'^(\d+)\.(\d+)\.(\d+)$');

  final int major;
  final int minor;
  final int patch;

  /// Reads `1.4.0`, or returns null for any other text.
  static AppVersion? tryParse(String text) {
    final match = _pattern.firstMatch(text);
    if (match == null) return null;

    final [major, minor, patch] = [
      for (final part in match.groups([1, 2, 3])) int.tryParse(part ?? ''),
    ];
    if (major == null || minor == null || patch == null) return null;

    return AppVersion(major, minor, patch);
  }

  /// Compares number by number: 1.10.0 is newer than 1.9.0.
  bool isAtLeast(AppVersion other) {
    if (major != other.major) return major > other.major;
    if (minor != other.minor) return minor > other.minor;

    return patch >= other.patch;
  }
}

/// The version of this app. `main.dart` replaces it with the real one that
/// `bootstrap` read, so only tests get the unknown one.
@Riverpod(keepAlive: true)
AppVersion appVersion(Ref ref) => AppVersion.unknown;
