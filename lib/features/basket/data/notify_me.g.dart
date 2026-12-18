// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notify_me.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether to tell the user when Wolt Market can be used. Saved on the
/// phone. Nothing sends the message yet: ordering is Phase 7.

@ProviderFor(NotifyMe)
final notifyMeProvider = NotifyMeProvider._();

/// Whether to tell the user when Wolt Market can be used. Saved on the
/// phone. Nothing sends the message yet: ordering is Phase 7.
final class NotifyMeProvider extends $NotifierProvider<NotifyMe, bool> {
  /// Whether to tell the user when Wolt Market can be used. Saved on the
  /// phone. Nothing sends the message yet: ordering is Phase 7.
  NotifyMeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notifyMeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notifyMeHash();

  @$internal
  @override
  NotifyMe create() => NotifyMe();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$notifyMeHash() => r'36cdafb44779ea4e32558e5379f2c7d902a0baf6';

/// Whether to tell the user when Wolt Market can be used. Saved on the
/// phone. Nothing sends the message yet: ordering is Phase 7.

abstract class _$NotifyMe extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
