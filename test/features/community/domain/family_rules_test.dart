import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/community/domain/services/family_rules.dart';

void main() {
  test('a code is read from what was typed or pasted', () {
    expect(FamilyRules.codeIn('k3x9m2pq7r'), 'k3x9m2pq7r');
    expect(FamilyRules.codeIn(' K3X9 M2PQ 7R '), 'k3x9m2pq7r');
    expect(
      FamilyRules.codeIn('https://example.dev/f/k3x9m2pq7r'),
      'k3x9m2pq7r',
    );
  });

  test('something else is not a code', () {
    expect(FamilyRules.codeIn(''), isNull);
    expect(FamilyRules.codeIn('k3x9'), isNull);
    expect(FamilyRules.codeIn('k3x9m2pq7r8'), isNull);
  });
}
