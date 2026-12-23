// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_follower.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Opens the pages that links from our website lead to, above the page that
/// is open.
///
/// Someone who is invited often has no account yet, and making one leads to
/// Profile. So an invitation is remembered and opens again once they have
/// picked their `@name`.

@ProviderFor(LinkFollower)
final linkFollowerProvider = LinkFollowerProvider._();

/// Opens the pages that links from our website lead to, above the page that
/// is open.
///
/// Someone who is invited often has no account yet, and making one leads to
/// Profile. So an invitation is remembered and opens again once they have
/// picked their `@name`.
final class LinkFollowerProvider extends $NotifierProvider<LinkFollower, void> {
  /// Opens the pages that links from our website lead to, above the page that
  /// is open.
  ///
  /// Someone who is invited often has no account yet, and making one leads to
  /// Profile. So an invitation is remembered and opens again once they have
  /// picked their `@name`.
  LinkFollowerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'linkFollowerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$linkFollowerHash();

  @$internal
  @override
  LinkFollower create() => LinkFollower();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$linkFollowerHash() => r'd10f1c8bf9dff2ded5ccbfcd0a0b47cba0d691d3';

/// Opens the pages that links from our website lead to, above the page that
/// is open.
///
/// Someone who is invited often has no account yet, and making one leads to
/// Profile. So an invitation is remembered and opens again once they have
/// picked their `@name`.

abstract class _$LinkFollower extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
