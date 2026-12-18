import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/features/basket/data/repositories/local_basket_repository.dart';
import 'package:mise/features/basket/domain/repositories/basket_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'basket_repository_provider.g.dart';

/// Where the app gets the basket and saves it: on the phone.
@riverpod
BasketRepository basketRepository(Ref ref) {
  return LocalBasketRepository(ref.watch(localStoreProvider));
}
