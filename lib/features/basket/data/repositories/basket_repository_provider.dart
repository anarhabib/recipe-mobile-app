import 'package:mise/features/basket/data/repositories/fake_basket_repository.dart';
import 'package:mise/features/basket/domain/repositories/basket_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'basket_repository_provider.g.dart';

/// Where the app gets the basket. Phase 3 swaps this one line for a
/// repository that saves it on the phone.
@riverpod
BasketRepository basketRepository(Ref ref) => const FakeBasketRepository();
