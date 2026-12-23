import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/links/nush_site.dart';

void main() {
  test('the app and the website use the same address', () {
    final site = jsonDecode(File('web/site.json').readAsStringSync());

    expect(site, containsPair('url', 'https://${NushSite.host}'));
  });
}
