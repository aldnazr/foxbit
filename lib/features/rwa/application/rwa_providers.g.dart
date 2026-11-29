// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rwa_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(rwaRemoteSource)
final rwaRemoteSourceProvider = RwaRemoteSourceProvider._();

final class RwaRemoteSourceProvider
    extends
        $FunctionalProvider<RwaRemoteSource, RwaRemoteSource, RwaRemoteSource>
    with $Provider<RwaRemoteSource> {
  RwaRemoteSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rwaRemoteSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rwaRemoteSourceHash();

  @$internal
  @override
  $ProviderElement<RwaRemoteSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RwaRemoteSource create(Ref ref) {
    return rwaRemoteSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RwaRemoteSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RwaRemoteSource>(value),
    );
  }
}

String _$rwaRemoteSourceHash() => r'533861c430fdd0770edd680fe9716f9269f6c564';

/// State UI tab RWA disimpan di provider supaya pull-to-refresh di MarketPage
/// tahu list mana yang sedang tampil, dan filter bertahan saat pindah tab.

@ProviderFor(RwaFilter)
final rwaFilterProvider = RwaFilterProvider._();

/// State UI tab RWA disimpan di provider supaya pull-to-refresh di MarketPage
/// tahu list mana yang sedang tampil, dan filter bertahan saat pindah tab.
final class RwaFilterProvider
    extends $NotifierProvider<RwaFilter, RwaFilterState> {
  /// State UI tab RWA disimpan di provider supaya pull-to-refresh di MarketPage
  /// tahu list mana yang sedang tampil, dan filter bertahan saat pindah tab.
  RwaFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rwaFilterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rwaFilterHash();

  @$internal
  @override
  RwaFilter create() => RwaFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RwaFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RwaFilterState>(value),
    );
  }
}

String _$rwaFilterHash() => r'c08bc96a4b421b3bbfd7aba0f61f3be708bc3e71';

/// State UI tab RWA disimpan di provider supaya pull-to-refresh di MarketPage
/// tahu list mana yang sedang tampil, dan filter bertahan saat pindah tab.

abstract class _$RwaFilter extends $Notifier<RwaFilterState> {
  RwaFilterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<RwaFilterState, RwaFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RwaFilterState, RwaFilterState>,
              RwaFilterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Kurs USD ke mata uang tampilan. API RWA hanya USD, jadi untuk IDR dipakai
/// rasio harga BTC IDR terhadap USD dari [fiatPricesProvider]. Kalau kurs
/// gagal dimuat, tampilan jatuh ke USD dengan simbol `$` yang jujur.

@ProviderFor(rwaFx)
final rwaFxProvider = RwaFxProvider._();

/// Kurs USD ke mata uang tampilan. API RWA hanya USD, jadi untuk IDR dipakai
/// rasio harga BTC IDR terhadap USD dari [fiatPricesProvider]. Kalau kurs
/// gagal dimuat, tampilan jatuh ke USD dengan simbol `$` yang jujur.

final class RwaFxProvider
    extends $FunctionalProvider<AsyncValue<RwaFx>, RwaFx, FutureOr<RwaFx>>
    with $FutureModifier<RwaFx>, $FutureProvider<RwaFx> {
  /// Kurs USD ke mata uang tampilan. API RWA hanya USD, jadi untuk IDR dipakai
  /// rasio harga BTC IDR terhadap USD dari [fiatPricesProvider]. Kalau kurs
  /// gagal dimuat, tampilan jatuh ke USD dengan simbol `$` yang jujur.
  RwaFxProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rwaFxProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rwaFxHash();

  @$internal
  @override
  $FutureProviderElement<RwaFx> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<RwaFx> create(Ref ref) {
    return rwaFx(ref);
  }
}

String _$rwaFxHash() => r'e834fb06423ad59adc50deaefe4a79c0a99a7c23';

/// Seluruh RWA (termasuk non-tokenized), dipakai untuk pencarian.

@ProviderFor(rwaList)
final rwaListProvider = RwaListProvider._();

/// Seluruh RWA (termasuk non-tokenized), dipakai untuk pencarian.

final class RwaListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<RwaSummary>>,
          List<RwaSummary>,
          FutureOr<List<RwaSummary>>
        >
    with $FutureModifier<List<RwaSummary>>, $FutureProvider<List<RwaSummary>> {
  /// Seluruh RWA (termasuk non-tokenized), dipakai untuk pencarian.
  RwaListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rwaListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rwaListHash();

  @$internal
  @override
  $FutureProviderElement<List<RwaSummary>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<RwaSummary>> create(Ref ref) {
    return rwaList(ref);
  }
}

String _$rwaListHash() => r'73d852ff535c6ccab8ecf3f541378affa7167b8f';

@ProviderFor(rwaIssuers)
final rwaIssuersProvider = RwaIssuersProvider._();

final class RwaIssuersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<RwaIssuerSummary>>,
          List<RwaIssuerSummary>,
          FutureOr<List<RwaIssuerSummary>>
        >
    with
        $FutureModifier<List<RwaIssuerSummary>>,
        $FutureProvider<List<RwaIssuerSummary>> {
  RwaIssuersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rwaIssuersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rwaIssuersHash();

  @$internal
  @override
  $FutureProviderElement<List<RwaIssuerSummary>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<RwaIssuerSummary>> create(Ref ref) {
    return rwaIssuers(ref);
  }
}

String _$rwaIssuersHash() => r'717209f4b84657ce28fe372bbdd46a427e32e707';

@ProviderFor(rwaDetail)
final rwaDetailProvider = RwaDetailFamily._();

final class RwaDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<RwaDetail>,
          RwaDetail,
          FutureOr<RwaDetail>
        >
    with $FutureModifier<RwaDetail>, $FutureProvider<RwaDetail> {
  RwaDetailProvider._({
    required RwaDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'rwaDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$rwaDetailHash();

  @override
  String toString() {
    return r'rwaDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<RwaDetail> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<RwaDetail> create(Ref ref) {
    final argument = this.argument as String;
    return rwaDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RwaDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$rwaDetailHash() => r'2d17c23061ccb843d209d64d2d75448cd392653f';

final class RwaDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<RwaDetail>, String> {
  RwaDetailFamily._()
    : super(
        retry: null,
        name: r'rwaDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RwaDetailProvider call(String id) =>
      RwaDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'rwaDetailProvider';
}

@ProviderFor(rwaIssuerDetail)
final rwaIssuerDetailProvider = RwaIssuerDetailFamily._();

final class RwaIssuerDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<RwaIssuerDetail>,
          RwaIssuerDetail,
          FutureOr<RwaIssuerDetail>
        >
    with $FutureModifier<RwaIssuerDetail>, $FutureProvider<RwaIssuerDetail> {
  RwaIssuerDetailProvider._({
    required RwaIssuerDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'rwaIssuerDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$rwaIssuerDetailHash();

  @override
  String toString() {
    return r'rwaIssuerDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<RwaIssuerDetail> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RwaIssuerDetail> create(Ref ref) {
    final argument = this.argument as String;
    return rwaIssuerDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RwaIssuerDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$rwaIssuerDetailHash() => r'4d44a50f4ea4b1ea9d07a038fd99dcced663217d';

final class RwaIssuerDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<RwaIssuerDetail>, String> {
  RwaIssuerDetailFamily._()
    : super(
        retry: null,
        name: r'rwaIssuerDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RwaIssuerDetailProvider call(String id) =>
      RwaIssuerDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'rwaIssuerDetailProvider';
}

/// Pasar RWA berpaginasi. [assetType] null berarti semua jenis.

@ProviderFor(RwaMarketsController)
final rwaMarketsControllerProvider = RwaMarketsControllerFamily._();

/// Pasar RWA berpaginasi. [assetType] null berarti semua jenis.
final class RwaMarketsControllerProvider
    extends $AsyncNotifierProvider<RwaMarketsController, RwaMarketsState> {
  /// Pasar RWA berpaginasi. [assetType] null berarti semua jenis.
  RwaMarketsControllerProvider._({
    required RwaMarketsControllerFamily super.from,
    required String? super.argument,
  }) : super(
         retry: null,
         name: r'rwaMarketsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$rwaMarketsControllerHash();

  @override
  String toString() {
    return r'rwaMarketsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  RwaMarketsController create() => RwaMarketsController();

  @override
  bool operator ==(Object other) {
    return other is RwaMarketsControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$rwaMarketsControllerHash() =>
    r'a23ba4e23a3167dc712f783741c3e0ba10c37a0c';

/// Pasar RWA berpaginasi. [assetType] null berarti semua jenis.

final class RwaMarketsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          RwaMarketsController,
          AsyncValue<RwaMarketsState>,
          RwaMarketsState,
          FutureOr<RwaMarketsState>,
          String?
        > {
  RwaMarketsControllerFamily._()
    : super(
        retry: null,
        name: r'rwaMarketsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Pasar RWA berpaginasi. [assetType] null berarti semua jenis.

  RwaMarketsControllerProvider call(String? assetType) =>
      RwaMarketsControllerProvider._(argument: assetType, from: this);

  @override
  String toString() => r'rwaMarketsControllerProvider';
}

/// Pasar RWA berpaginasi. [assetType] null berarti semua jenis.

abstract class _$RwaMarketsController extends $AsyncNotifier<RwaMarketsState> {
  late final _$args = ref.$arg as String?;
  String? get assetType => _$args;

  FutureOr<RwaMarketsState> build(String? assetType);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<RwaMarketsState>, RwaMarketsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<RwaMarketsState>, RwaMarketsState>,
              AsyncValue<RwaMarketsState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
