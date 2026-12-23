// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incoming_links.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the app gets its links from. A provider, so tests can send one
/// without a real phone.

@ProviderFor(incomingLinks)
final incomingLinksProvider = IncomingLinksProvider._();

/// Where the app gets its links from. A provider, so tests can send one
/// without a real phone.

final class IncomingLinksProvider
    extends $FunctionalProvider<IncomingLinks, IncomingLinks, IncomingLinks>
    with $Provider<IncomingLinks> {
  /// Where the app gets its links from. A provider, so tests can send one
  /// without a real phone.
  IncomingLinksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'incomingLinksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$incomingLinksHash();

  @$internal
  @override
  $ProviderElement<IncomingLinks> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  IncomingLinks create(Ref ref) {
    return incomingLinks(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IncomingLinks value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IncomingLinks>(value),
    );
  }
}

String _$incomingLinksHash() => r'71eacd29eef8b8f60bd736d8c5bc9e36fa27a2c4';
