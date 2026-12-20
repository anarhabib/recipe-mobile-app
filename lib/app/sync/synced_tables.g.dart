// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'synced_tables.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Everything that goes to the user's account.

@ProviderFor(syncedTables)
final syncedTablesProvider = SyncedTablesProvider._();

/// Everything that goes to the user's account.

final class SyncedTablesProvider
    extends
        $FunctionalProvider<
          List<SyncedTable>,
          List<SyncedTable>,
          List<SyncedTable>
        >
    with $Provider<List<SyncedTable>> {
  /// Everything that goes to the user's account.
  SyncedTablesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncedTablesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncedTablesHash();

  @$internal
  @override
  $ProviderElement<List<SyncedTable>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<SyncedTable> create(Ref ref) {
    return syncedTables(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<SyncedTable> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<SyncedTable>>(value),
    );
  }
}

String _$syncedTablesHash() => r'9b410684065c16cfdf8c38b93bfcffd2e81e515c';
