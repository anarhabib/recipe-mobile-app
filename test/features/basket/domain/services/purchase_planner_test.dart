import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/basket/domain/entities/purchase.dart';
import 'package:nush/features/basket/domain/services/purchase_planner.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:nush/features/recipes/domain/entities/pack_kind.dart';
import 'package:nush/features/recipes/domain/entities/pack_unit.dart';
import 'package:nush/features/recipes/domain/entities/sold_as.dart';

import '../../../recipes/domain/recipe_builders.dart';

void main() {
  SoldAs packs(
    List<double> sizes, {
    PackUnit unit = PackUnit.gram,
    double gramsPerUnit = 1,
  }) {
    return SoldAs.inPacks(
      kind: PackKind.pack,
      sizes: sizes,
      unit: unit,
      gramsPerUnit: gramsPerUnit,
    );
  }

  (int, double) planned(SoldAs sold, double grams) {
    final ingredient = testIngredient(sold: sold);
    final purchase = PurchasePlanner.plan(ingredient, grams) as PurchasePacks;

    return (purchase.count, purchase.size);
  }

  group('packs', () {
    test('the smallest one that is enough', () {
      final butter = packs([500, 180, 200, 250]);

      expect(planned(butter, 180), (1, 180));
      expect(planned(butter, 181), (1, 200));
      expect(planned(butter, 251), (1, 500));
    });

    test('more than the biggest: few packs, then the smallest size', () {
      final butter = packs([180, 200, 250, 500]);

      expect(planned(butter, 700), (2, 500));
      expect(planned(butter, 1000), (2, 500));
      expect(planned(packs([400, 500]), 800), (2, 400));
    });

    test('0.5 g of saffron is 5 packs of 0.1 g, not 6', () {
      expect(planned(packs([0.1]), 0.5), (5, 0.1));
      expect(planned(packs([0.1]), 0.3), (3, 0.1));
    });

    test('millilitres are not grams', () {
      final oil = packs(
        [250, 500],
        unit: PackUnit.millilitre,
        gramsPerUnit: 0.91,
      );

      expect(planned(oil, 227), (1, 250));
      expect(planned(oil, 240), (1, 500));
    });

    test('eggs are counted', () {
      final eggs = testIngredient(
        unit: IngredientUnit.piece,
        gramsPerUnit: 50,
        sold: packs([10], unit: PackUnit.piece, gramsPerUnit: 50),
      );

      expect(
        PurchasePlanner.plan(eggs, 11),
        isA<PurchasePacks>().having((packs) => packs.count, 'count', 2),
      );
      expect(PurchasePlanner.boughtFor(eggs, 4), 10);
    });
  });

  test('loose things are weighed in steps of 50 g', () {
    final onion = testIngredient(
      unit: IngredientUnit.piece,
      gramsPerUnit: 110,
      sold: const SoldAs.byWeight(),
    );

    expect(PurchasePlanner.plan(onion, 1), const Purchase.weight(150));
    expect(PurchasePlanner.plan(onion, 5), const Purchase.weight(550));
    expect(PurchasePlanner.boughtFor(onion, 1), closeTo(150 / 110, 1e-9));
  });

  test('half an avocado is a whole one', () {
    final avocado = testIngredient(
      unit: IngredientUnit.piece,
      sold: const SoldAs.byPiece(),
    );

    expect(PurchasePlanner.plan(avocado, 0.5), const Purchase.pieces(1));
    expect(PurchasePlanner.boughtFor(avocado, 0.5), 1);
  });

  test('without a known size, only what is needed is bought', () {
    final herb = testIngredient(sold: const SoldAs.byBunch());
    final unknown = testIngredient();

    expect(PurchasePlanner.plan(herb, 70), const Purchase.bunches());
    expect(PurchasePlanner.plan(unknown, 70), const Purchase.asNeeded());
    expect(PurchasePlanner.boughtFor(herb, 70), 70);
    expect(PurchasePlanner.boughtFor(unknown, 70), 70);
    expect(PurchasePlanner.boughtFor(unknown, 0), 0);
  });
}
