import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/utils/whatsapp_link.dart';

void main() {
  test('keeps spaces, lines, signs and our letters', () {
    const text = 'Çörək & süd: 1+1\n≈ 50% 🛒';
    final link = whatsAppLink(text);

    expect('$link', startsWith('whatsapp://send?text='));
    expect(link.queryParameters['text'], text);
    // WhatsApp would show a "+" as it is.
    expect('$link', isNot(contains('+')));
    expect('$link', contains('%20'));
  });
}
