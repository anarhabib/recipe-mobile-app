import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/flags/app_version.dart';

void main() {
  bool isAtLeast(String version, String oldest) {
    return AppVersion.tryParse(version)!
        .isAtLeast(AppVersion.tryParse(oldest)!);
  }

  test('versions are compared number by number', () {
    expect(isAtLeast('1.10.0', '1.9.0'), isTrue);
    expect(isAtLeast('1.9.0', '1.10.0'), isFalse);
    expect(isAtLeast('2.0.0', '1.9.9'), isTrue);
    expect(isAtLeast('1.9.9', '2.0.0'), isFalse);
    expect(isAtLeast('1.4.2', '1.4.3'), isFalse);
    expect(isAtLeast('1.4.3', '1.4.3'), isTrue);
  });

  test('other texts are not a version', () {
    for (final text in ['', '1.4', '1.4.0-beta', '1.4.0.1', 'new']) {
      expect(AppVersion.tryParse(text), isNull, reason: text);
    }
  });
}
