import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/features/basket/data/repositories/local_basket_repository.dart';
import 'package:nush/features/basket/domain/repositories/basket_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'basket_repository_provider.g.dart';

/// Where the app gets the basket and saves it: on the phone.
@riverpod
BasketRepository basketRepository(Ref ref) {
  return LocalBasketRepository(ref.watch(localStoreProvider));
}
