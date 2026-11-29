import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/application/rwa_providers.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';
import 'package:foxbit/features/rwa/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';
import 'package:foxbit/shared/widgets/coin_price_column.dart';
import 'package:foxbit/shared/widgets/error_handler.dart';

const _maxSearchResults = 50;

/// Isi tab RWA di MarketPage. Mengembalikan sliver, sama seperti
/// CryptoTabBar dan TrendingCoinTabBar.
class RwaTabBar extends ConsumerStatefulWidget {
  const RwaTabBar({super.key});

  @override
  ConsumerState<RwaTabBar> createState() => _RwaTabBarState();
}

class _RwaTabBarState extends ConsumerState<RwaTabBar> {
  static const _types = <String?>[null, 'stock', 'commodity', 'etf'];

  late final TextEditingController _search;

  @override
  void initState() {
    super.initState();
    _search = TextEditingController(text: ref.read(rwaFilterProvider).query);
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(rwaFilterProvider);
    final notifier = ref.read(rwaFilterProvider.notifier);
    final bottomSpacer = MediaQuery.viewPaddingOf(context).bottom + 88;
    final searching = filter.query.trim().isNotEmpty;

    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: _ViewSwitch(
                selected: filter.view,
                onChanged: notifier.setView,
              ),
            ),
          ),
        ),
        if (filter.view == RwaView.assets) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
              child: TextField(
                controller: _search,
                textInputAction: TextInputAction.search,
                autocorrect: false,
                enableSuggestions: false,
                onChanged: notifier.setQuery,
                decoration: InputDecoration(
                  hintText: 'Cari nama atau simbol, mis. Gold atau AAPL',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: filter.query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Hapus pencarian',
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () {
                            _search.clear();
                            notifier.setQuery('');
                          },
                        ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(child: _typeRow(filter, notifier)),
          if (searching)
            _SearchSliver(query: filter.query, assetType: filter.assetType)
          else
            _MarketSliver(assetType: filter.assetType),
        ] else
          const _IssuerSliver(),
        SliverToBoxAdapter(child: SizedBox(height: bottomSpacer)),
      ],
    );
  }

  Widget _typeRow(RwaFilterState filter, RwaFilter notifier) {
    return SizedBox(
      height: 52,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _types.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final type = _types[index];
          return _FilterPill(
            label: type == null ? 'Semua' : rwaTypeLabel(type),
            selected: type == filter.assetType,
            onTap: () => notifier.setAssetType(type),
          );
        },
      ),
    );
  }
}

class _ViewSwitch extends StatelessWidget {
  final RwaView selected;
  final ValueChanged<RwaView> onChanged;

  const _ViewSwitch({required this.selected, required this.onChanged});

  static const _labels = {RwaView.assets: 'Aset', RwaView.issuers: 'Penerbit'};

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.outline.withAlpha(36),
        borderRadius: BorderRadius.circular(AppDesign.r10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final view in RwaView.values)
            _ViewButton(
              label: _labels[view]!,
              selected: view == selected,
              onTap: () => onChanged(view),
            ),
        ],
      ),
    );
  }
}

class _ViewButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ViewButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accent = appAccentColor(context);
    final radius = BorderRadius.circular(8);
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 150);

    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          splashColor: accent.withValues(alpha: 0.14),
          highlightColor: Colors.transparent,
          child: SizedBox(
            height: 44,
            child: Center(
              child: AnimatedContainer(
                duration: duration,
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected
                      ? accent.withValues(alpha: 0.12)
                      : Colors.transparent,
                  borderRadius: radius,
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected
                        ? defaultTitleColor(context)
                        : defaultSecondaryColor(context),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accent = appAccentColor(context);
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppDesign.base;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppDesign.full),
          splashColor: accent.withValues(alpha: 0.14),
          highlightColor: Colors.transparent,
          child: Center(
            child: AnimatedContainer(
              duration: duration,
              curve: AppDesign.curve,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: selected
                    ? accent.withValues(alpha: 0.18)
                    : defaultContainer(context),
                borderRadius: BorderRadius.circular(AppDesign.full),
              ),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected
                      ? defaultTitleColor(context)
                      : defaultSecondaryColor(context),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Pasar RWA (`/rwas/markets`) dengan paginasi otomatis.
class _MarketSliver extends ConsumerWidget {
  final String? assetType;

  const _MarketSliver({required this.assetType});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = rwaMarketsControllerProvider(assetType);
    final marketsAsync = ref.watch(provider);
    final notifier = ref.read(provider.notifier);
    final fx = ref.watch(rwaFxProvider).value;

    return marketsAsync.when(
      loading: () => const _ListSkeleton(),
      error: (e, _) => _ErrorSliver(
        message: e.toString(),
        onRetry: () => ref.invalidate(provider),
      ),
      data: (state) {
        if (fx == null) return const _ListSkeleton();

        final items = state.items;
        if (items.isEmpty) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: RwaMessageCard(
                icon: Icons.search_off,
                title: 'Belum ada aset untuk filter ini',
                body: 'Pilih jenis aset lain atau tampilkan semua.',
                actionLabel: assetType == null ? null : 'Tampilkan semua',
                onAction: assetType == null
                    ? null
                    : () => ref
                          .read(rwaFilterProvider.notifier)
                          .setAssetType(null),
              ),
            ),
          );
        }

        return SliverList.builder(
          itemCount: items.length + 1,
          itemBuilder: (context, index) {
            if (index == items.length) {
              return _ListFooter(state: state, onRetry: notifier.fetchNextPage);
            }

            final nearEnd = index >= items.length - 6;
            if (nearEnd &&
                state.hasMore &&
                !state.isLoadingMore &&
                !state.loadMoreFailed) {
              Future.microtask(notifier.fetchNextPage);
            }
            return _MarketTile(item: items[index], fx: fx);
          },
        );
      },
    );
  }
}

/// Pencarian lokal atas `/rwas/list` (semua RWA, termasuk yang belum
/// ditokenisasi).
class _SearchSliver extends ConsumerWidget {
  final String query;
  final String? assetType;

  const _SearchSliver({required this.query, required this.assetType});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listAsync = ref.watch(rwaListProvider);

    return listAsync.when(
      loading: () => const _ListSkeleton(),
      error: (e, _) => _ErrorSliver(
        message: e.toString(),
        onRetry: () => ref.invalidate(rwaListProvider),
      ),
      data: (all) {
        final q = query.trim().toLowerCase();

        bool matches(RwaSummary a) =>
            (assetType == null || a.assetType == assetType) &&
            (a.name.toLowerCase().contains(q) ||
                a.symbol.toLowerCase().contains(q));

        final hits = all.where(matches).toList()
          ..sort((a, b) => _compare(a, b, q));

        if (hits.isEmpty) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: RwaMessageCard(
                icon: Icons.search_off,
                title: 'Tidak ada hasil untuk "${query.trim()}"',
                body: 'Periksa ejaan atau ubah filter jenis aset.',
              ),
            ),
          );
        }

        final shown = hits.take(_maxSearchResults).toList();
        final truncated = hits.length > shown.length;

        return SliverList.builder(
          itemCount: shown.length + (truncated ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == shown.length) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Text(
                  'Menampilkan ${shown.length} dari ${hits.length} hasil. '
                  'Persempit pencarian untuk melihat yang lain.',
                  style: TextStyle(
                    fontSize: 12,
                    color: defaultSecondaryColor(context),
                  ),
                ),
              );
            }
            return _SummaryTile(item: shown[index]);
          },
        );
      },
    );
  }
}

int _rank(RwaSummary a, String q) {
  final name = a.name.toLowerCase();
  final symbol = a.symbol.toLowerCase();
  if (name == q || symbol == q) return 0;
  if (name.startsWith(q) || symbol.startsWith(q)) return 1;
  return 2;
}

int _compare(RwaSummary a, RwaSummary b, String q) {
  final byRank = _rank(a, q).compareTo(_rank(b, q));
  if (byRank != 0) return byRank;
  return a.name.toLowerCase().compareTo(b.name.toLowerCase());
}

/// Daftar penerbit (`/rwas/issuers/list`).
class _IssuerSliver extends ConsumerWidget {
  const _IssuerSliver();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final issuersAsync = ref.watch(rwaIssuersProvider);

    return issuersAsync.when(
      loading: () => const _ListSkeleton(),
      error: (e, _) => _ErrorSliver(
        message: e.toString(),
        onRetry: () => ref.invalidate(rwaIssuersProvider),
      ),
      data: (issuers) {
        if (issuers.isEmpty) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: RwaMessageCard(
                icon: Icons.search_off,
                title: 'Belum ada penerbit',
                body: 'Tarik ke bawah untuk memuat ulang.',
              ),
            ),
          );
        }

        final sorted = [
          ...issuers,
        ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

        return SliverList.builder(
          itemCount: sorted.length,
          itemBuilder: (context, index) => _IssuerTile(issuer: sorted[index]),
        );
      },
    );
  }
}

class _MarketTile extends StatelessWidget {
  final RwaMarket item;
  final RwaFx fx;

  const _MarketTile({required this.item, required this.fx});

  @override
  Widget build(BuildContext context) {
    final data = item.tokenizedMarketData;
    final price = data.currentPrice;
    final change = data.priceChangePercentage24h;
    final spark = data.sparklineIn7d?.price ?? const <double>[];
    final sparkColor = (change ?? 0) >= 0
        ? positiveColor(context)
        : negativeColor(context);

    return ListTile(
      key: ValueKey(item.id),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      onTap: () => context.push('/rwa/${Uri.encodeComponent(item.id)}'),
      leading: RwaAvatar(
        label: item.name,
        imageUrl: item.image.replaceAll('/large/', '/small/'),
      ),
      title: Text(
        item.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
      subtitle: Row(
        children: [
          Flexible(
            child: Text(
              item.symbol.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(fontSize: 12, letterSpacing: 0.5),
            ),
          ),
          const SizedBox(width: 6),
          RwaTypeTag(type: item.assetType),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CoinPriceColumn(
            price: price == null ? null : fx.convert(price),
            priceChangePercentage24h: change,
            currency: fx.currency,
          ),
          if (spark.length > 2) ...[
            const SizedBox(width: 14),
            ExcludeSemantics(
              child: RwaSparkline(
                prices: spark,
                color: sparkColor,
                width: 56,
                height: 28,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  final RwaSummary item;

  const _SummaryTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: ValueKey(item.id),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      onTap: () => context.push('/rwa/${Uri.encodeComponent(item.id)}'),
      leading: RwaAvatar(label: item.name),
      title: Text(
        item.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
      subtitle: Row(
        children: [
          Flexible(
            child: Text(
              item.symbol.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(fontSize: 12, letterSpacing: 0.5),
            ),
          ),
          const SizedBox(width: 6),
          RwaTypeTag(type: item.assetType),
        ],
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: defaultSecondaryColor(context),
      ),
    );
  }
}

class _IssuerTile extends StatelessWidget {
  final RwaIssuerSummary issuer;

  const _IssuerTile({required this.issuer});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: ValueKey(issuer.id),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      onTap: () =>
          context.push('/rwa/issuers/${Uri.encodeComponent(issuer.id)}'),
      leading: RwaAvatar(label: issuer.name),
      title: Text(
        issuer.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: defaultSecondaryColor(context),
      ),
    );
  }
}

class _ListFooter extends StatelessWidget {
  final RwaMarketsState state;
  final VoidCallback onRetry;

  const _ListFooter({required this.state, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    if (state.isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (state.loadMoreFailed) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Center(
          child: TextButton(
            onPressed: onRetry,
            child: const Text('Gagal memuat lanjutan. Ketuk untuk coba lagi'),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}

class _ErrorSliver extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorSliver({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: ErrorHandler(errorText: message, onPressed: onRetry),
    );
  }
}

class _ListSkeleton extends StatelessWidget {
  const _ListSkeleton();

  @override
  Widget build(BuildContext context) {
    return Skeletonizer.sliver(
      child: SliverList.builder(
        itemCount: 8,
        itemBuilder: (context, index) => const ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 20),
          leading: Bone.circle(size: 40),
          title: Bone.text(words: 2),
          subtitle: Bone.text(words: 1),
          trailing: Bone(width: 80, height: 32, uniRadius: 8),
        ),
      ),
    );
  }
}
