// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_visibility_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BalanceVisibilityController)
final balanceVisibilityControllerProvider =
    BalanceVisibilityControllerProvider._();

final class BalanceVisibilityControllerProvider
    extends $NotifierProvider<BalanceVisibilityController, bool> {
  BalanceVisibilityControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'balanceVisibilityControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$balanceVisibilityControllerHash();

  @$internal
  @override
  BalanceVisibilityController create() => BalanceVisibilityController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$balanceVisibilityControllerHash() =>
    r'30b4cee76aeebfa6d1f48ebe6ab4042c2615f2de';

abstract class _$BalanceVisibilityController extends $Notifier<bool> {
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
