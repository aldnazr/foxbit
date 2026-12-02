import 'package:foxbit/shared/widgets/default_appbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/portofolio/application/portofolio_controller.dart';
import 'package:foxbit/features/portofolio/presentation/widgets/asset_table.dart';
import 'package:foxbit/features/portofolio/presentation/widgets/empty_portofolio.dart';
import 'package:foxbit/features/settings/application/currency_controller.dart';
import 'package:foxbit/shared/models/coin_detail_args.dart';
import 'package:foxbit/shared/models/market_model.dart';
import 'package:foxbit/shared/models/portofolio_model.dart';

class const PortofolioPage({super.key}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<PortofolioPage> createState() => _PortofolioPageState();
}

class _PortofolioPageState extends ConsumerState<PortofolioPage> {
  Future<void> _refresh(DisplayCurrency currency) async {
    ref.invalidate(portofolioControllerProvider);
    ref.invalidate(portofolioMarketsProvider(currency));
    await ref.read(portofolioControllerProvider.future);
  }

  @override
  Widget build(BuildContext context) {
    final currency = ref.watch(currencyControllerProvider);
    final portoAsync = ref.watch(portofolioControllerProvider);

    return Scaffold(
      appBar: const DefaultAppbar(title: 'Portofolio'),
      body: portoAsync.when(
        skipLoadingOnRefresh: true,
        loading: () {
          final bottomSpacer = MediaQuery.viewPaddingOf(context).bottom + 88;
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                const AssetTableSkeleton(),
                SizedBox(height: bottomSpacer),
              ],
            ),
          );
        },
        error: (err, st) => Center(child: Text('Error: $err')),
        data: (portofolioList) {
          if (portofolioList.isEmpty) {
            return RefreshIndicator(
              onRefresh: () => _refresh(currency),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: EmptyPortofolio(onAddTap: () => context.go('/market')),
              ),
            );
          }

          final marketsAsync = ref.watch(portofolioMarketsProvider(currency));
          final markets = marketsAsync.value ?? const <String, MarketModel>{};
          final marketReady = marketsAsync.hasValue && !marketsAsync.hasError;
          final marketLoading = marketsAsync.isLoading && !marketReady;
          final bottomSpacer = MediaQuery.viewPaddingOf(context).bottom + 88;

          return RefreshIndicator(
            onRefresh: () => _refresh(currency),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  if (marketsAsync.hasError)
                    _MarketErrorNotice(
                      onRetry: () =>
                          ref.invalidate(portofolioMarketsProvider(currency)),
                    ),
                  AssetTable(
                    items: portofolioList,
                    markets: markets,
                    currency: currency,
                    marketReady: marketReady,
                    marketLoading: marketLoading,
                    onCoinTap: (item) => _openCoin(context, item),
                  ),
                  SizedBox(height: bottomSpacer),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _openCoin(BuildContext context, PortofolioModel data) {
    context.push(
      '/coin/${data.id}',
      extra: CoinDetailArgs(
        id: data.id,
        name: data.name,
        symbol: data.symbol,
        image: data.image,
        marketCapRank: data.marketCapRank,
      ),
    );
  }
}

class const _MarketErrorNotice({required final VoidCallback onRetry})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Harga belum bisa dimuat.',
              style: TextStyle(
                fontSize: 12,
                color: defaultSecondaryColor(context),
              ),
            ),
          ),
          TextButton(onPressed: onRetry, child: const Text('Coba lagi')),
        ],
      ),
    );
  }
}
