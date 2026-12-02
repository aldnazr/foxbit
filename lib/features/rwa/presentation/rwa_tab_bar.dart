import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/features/rwa/application/rwa_providers.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_filter_pill.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_issuer_sliver.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_market_sliver.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_search_sliver.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/widgets/segmented_control.dart';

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
              child: SegmentedControl<RwaView>(
                values: RwaView.values,
                selected: filter.view,
                onChanged: notifier.setView,
                labelOf: (view) => switch (view) {
                  RwaView.assets => 'Aset',
                  RwaView.issuers => 'Penerbit',
                },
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
            RwaSearchSliver(query: filter.query, assetType: filter.assetType)
          else
            RwaMarketSliver(assetType: filter.assetType),
        ] else
          const RwaIssuerSliver(),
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
          return RwaFilterPill(
            label: type == null ? 'Semua' : rwaTypeLabel(type),
            selected: type == filter.assetType,
            onTap: () => notifier.setAssetType(type),
          );
        },
      ),
    );
  }
}
