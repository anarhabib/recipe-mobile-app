import 'package:nush/core/storage/local_store.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_store_provider.g.dart';

/// Where the app saves things. `main.dart` replaces it with the Hive store
/// that `bootstrap` opened, so only tests get this empty one.
@Riverpod(keepAlive: true)
LocalStore localStore(Ref ref) => MemoryLocalStore();
