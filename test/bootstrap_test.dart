import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/bootstrap.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the font licenses load and reach the licenses page', () async {
    registerFontLicenses();

    final licenses = await LicenseRegistry.licenses.toList();
    final packages = licenses.expand((license) => license.packages);

    expect(packages, containsAll(['Onest', 'Inter']));
  });
}
