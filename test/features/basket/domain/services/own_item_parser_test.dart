import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/basket/domain/entities/own_amount.dart';
import 'package:mise/features/basket/domain/services/own_item_parser.dart';

void main() {
  const read = {
    '2 çörək': ('çörək', OwnAmount(2, OwnUnit.piece)),
    'çörək 2': ('çörək', OwnAmount(2, OwnUnit.piece)),
    '3 ədəd ağ çörək': ('ağ çörək', OwnAmount(3, OwnUnit.piece)),
    'süd 1 l': ('süd', OwnAmount(1, OwnUnit.litre)),
    '1,5 kq alma': ('alma', OwnAmount(1.5, OwnUnit.kilogram)),
    '1.5KG apples': ('apples', OwnAmount(1.5, OwnUnit.kilogram)),
    'un 500q': ('un', OwnAmount(500, OwnUnit.gram)),
    '2 paket salfet': ('salfet', OwnAmount(2, OwnUnit.pack)),
    'яйца  10 шт.': ('яйца', OwnAmount(10, OwnUnit.piece)),
    '2 limon': ('limon', OwnAmount(2, OwnUnit.piece)),
    '7 Up 1 l': ('7 Up', OwnAmount(1, OwnUnit.litre)),
  };
  read.forEach((typed, expected) {
    test('"$typed" has an amount', () {
      final item = OwnItemParser.parse(typed);

      expect((item.name, item.amount), expected);
    });
  });

  const names = [
    'Çörək',
    '7up',
    'batareya 2032',
    'qaymaq 20%',
    '0 çörək',
    '2',
    '2 kq',
    '2 3',
  ];
  for (final name in names) {
    test('"$name" is only a name', () {
      final item = OwnItemParser.parse(name);

      expect((item.name, item.amount), (name, null));
    });
  }
}
