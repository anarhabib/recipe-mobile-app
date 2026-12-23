// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hidden_content.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What others don't see of the user's own things, and why, by the recipe's
/// id. `Report.wholeProfile` is the profile. Empty without an answer: then
/// the app says nothing about it.

@ProviderFor(hiddenContent)
final hiddenContentProvider = HiddenContentProvider._();

/// What others don't see of the user's own things, and why, by the recipe's
/// id. `Report.wholeProfile` is the profile. Empty without an answer: then
/// the app says nothing about it.

final class HiddenContentProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, HiddenReason>>,
          Map<String, HiddenReason>,
          FutureOr<Map<String, HiddenReason>>
        >
    with
        $FutureModifier<Map<String, HiddenReason>>,
        $FutureProvider<Map<String, HiddenReason>> {
  /// What others don't see of the user's own things, and why, by the recipe's
  /// id. `Report.wholeProfile` is the profile. Empty without an answer: then
  /// the app says nothing about it.
  HiddenContentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hiddenContentProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hiddenContentHash();

  @$internal
  @override
  $FutureProviderElement<Map<String, HiddenReason>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, HiddenReason>> create(Ref ref) {
    return hiddenContent(ref);
  }
}

String _$hiddenContentHash() => r'70497bbce9c09c8bf53da859d8fd200a6528ba02';
