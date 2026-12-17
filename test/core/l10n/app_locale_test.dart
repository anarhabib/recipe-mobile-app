import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/l10n/app_locale.dart';

void main() {
  test('the app language starts as Azerbaijani', () {
    final container = ProviderContainer.test();

    expect(container.read(appLocaleProvider).languageCode, 'az');
  });
}
