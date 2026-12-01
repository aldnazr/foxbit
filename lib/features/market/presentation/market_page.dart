import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foxbit/features/rwa/application/rwa_providers.dart';
import 'package:foxbit/features/rwa/presentation/rwa_tab_bar.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:foxbit/features/market/application/market_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/market/presentation/widget/portfolio_hero_card.dart';
import 'package:foxbit/features/market/presentation/crypto_tab_bar.dart';
import 'package:foxbit/features/market/presentation/trending_coin_tab_bar.dart';
import 'package:foxbit/features/settings/application/currency_controller.dart';
import 'package:foxbit/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:foxbit/features/market/presentation/widget/home_appbar.dart';

class const MarketPage({super.key}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<MarketPage> createState() => _MarketTabState();
}

class _MarketTabState extends ConsumerState<MarketPage> {
  static const _tabs = ['All Coins', 'Trending Coins', 'RWA'];

  int _index = 0;

  Future<void> _onRefresh() async {
    if (_index == 0) {
      final currency = ref.read(currencyControllerProvider);
      await ref.read(marketControllerProvider(currency).notifier).refresh();
    } else if (_index == 1) {
      ref.invalidate(fiatPricesProvider);
      await ref.read(topCoinsControllerProvider.notifier).refresh();
    } else {
      await refreshRwa(ref);
    }
  }

  // Pagination pindah ke sini (sebelumnya di CryptoTabBar)
  bool _onScroll(ScrollNotification n) {
    if (_index != 0 || n.depth != 0) return false;

    final currency = ref.read(currencyControllerProvider);
    final state = ref.read(marketControllerProvider(currency)).value;
    if (state == null || state.isLoadingMore) return false;

    if (n.metrics.pixels >= n.metrics.maxScrollExtent * 0.9) {
      ref.read(marketControllerProvider(currency).notifier).fetchNextPage();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final currency = ref.watch(currencyControllerProvider);
    final marketAsync = ref.watch(marketControllerProvider(currency));
    final topCoinsAsync = ref.watch(topCoinsControllerProvider);
    final walletsAsync = ref.watch(walletsControllerProvider);

    final isLoadingPills = marketAsync.isLoading || topCoinsAsync.isLoading;

    return Scaffold(
      appBar: HomeAppbar(),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: NotificationListener(
          onNotification: _onScroll,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              if (walletsAsync.value?.isNotEmpty ?? false)
                const SliverToBoxAdapter(child: PortfolioHeroCard()),
              SliverPersistentHeader(
                pinned: true,
                delegate: _TabPillsDelegate(
                  tabs: _tabs,
                  selectedIndex: _index,
                  onSelect: (i) => setState(() => _index = i),
                  isLoading: isLoadingPills,
                ),
              ),
              switch (_index) {
                0 => const CryptoTabBar(),
                1 => const TrendingCoinTabBar(),
                _ => const RwaTabBar(),
              },
            ],
          ),
        ),
      ),
    );
  }
}

class _TabPillsDelegate({
  required final List<String> tabs,
  required final int selectedIndex,
  required final ValueChanged<int> onSelect,
  required final bool isLoading,
}) extends SliverPersistentHeaderDelegate {
  static const _height = 72.0;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  bool shouldRebuild(covariant _TabPillsDelegate old) =>
      old.selectedIndex != selectedIndex ||
      old.tabs != tabs ||
      old.isLoading != isLoading;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Skeletonizer(
        enabled: isLoading,
        child: Row(
          children: [
            for (var i = 0; i < tabs.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Builder(
                builder: (context) {
                  final selected = selectedIndex == i;
                  return GestureDetector(
                    onTap: () => onSelect(i),
                    child: AnimatedContainer(
                      duration: AppDesign.base,
                      curve: AppDesign.curve,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? appAccentColor(context).withValues(alpha: 0.18)
                            : defaultContainer(context),
                        borderRadius: BorderRadius.circular(AppDesign.full),
                      ),
                      child: Text(
                        tabs[i],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: selected ? .w700 : .w500,
                          color: selected
                              ? defaultTitleColor(context)
                              : defaultSecondaryColor(context),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
