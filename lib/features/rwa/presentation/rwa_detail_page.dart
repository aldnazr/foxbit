import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/shared/widgets/asset_detail_header.dart';
import 'package:foxbit/features/rwa/application/rwa_providers.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_detail_changes_card.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_detail_chart_card.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_detail_market_card.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_detail_perps_card.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_detail_skeleton.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_token_card.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';
import 'package:foxbit/shared/widgets/default_appbar.dart';
import 'package:foxbit/shared/widgets/error_handler.dart';
import 'package:material_ui/material_ui.dart';

class RwaDetailPage extends ConsumerWidget {
  final String id;

  const RwaDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(rwaDetailProvider(id));
    final detail = detailAsync.value;
    final fx = ref.watch(rwaFxProvider).value;

    Future<void> refresh() async {
      ref.invalidate(rwaDetailProvider(id));
      await ref
          .read(rwaDetailProvider(id).future)
          .then<void>((_) {}, onError: (_) {});
    }

    return Scaffold(
      appBar: DefaultAppbar(
        titleWidget: AssetDetailHeader(
          image: detail?.image.small ?? '',
          symbol: detail?.symbol ?? '',
          name: detail?.name ?? '',
          loading: detail == null && detailAsync.isLoading,
          assetType: detail?.assetType,
        ),
      ),
      body: detailAsync.when(
        loading: () => const RwaDetailSkeleton(),
        error: (e, _) => ErrorHandler(
          errorText: e.toString(),
          onPressed: () => ref.invalidate(rwaDetailProvider(id)),
        ),
        data: (detail) => fx == null
            ? const RwaDetailSkeleton()
            : RefreshIndicator(
                onRefresh: refresh,
                child: _DetailBody(detail: detail, fx: fx),
              ),
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  final RwaDetail detail;
  final RwaFx fx;

  const _DetailBody({required this.detail, required this.fx});

  @override
  Widget build(BuildContext context) {
    final data = detail.tokenizedMarketData;
    final perps = detail.perpsMarketData;
    final tokens = detail.tokens ?? const <RwaToken>[];
    final spark = data?.sparklineIn7d?.price ?? const <double>[];
    final chartColor = spark.length > 1 && spark.first > spark.last
        ? negativeColor(context)
        : positiveColor(context);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        MediaQuery.viewPaddingOf(context).bottom + 24,
      ),
      children: [
        if (data == null)
          const RwaMessageCard(
            icon: Icons.search_off,
            title: 'Belum ada data pasar token',
            body:
                'CoinGecko hanya menyediakan harga dan kapitalisasi pasar '
                'untuk RWA yang sudah ditokenisasi.',
          )
        else ...[
          if (spark.length > 1) ...[
            RwaDetailChartCard(prices: spark, fx: fx, color: chartColor),
            const SizedBox(height: 12),
          ],
          RwaDetailMarketCard(data: data, fx: fx),
          const SizedBox(height: 12),
          RwaDetailChangesCard(data: data),
        ],
        if (perps != null &&
            (perps.volume24h != null || perps.openInterest24h != null)) ...[
          const SizedBox(height: 12),
          RwaDetailPerpsCard(perps: perps, fx: fx),
        ],
        if (tokens.isNotEmpty) ...[
          const SizedBox(height: 24),
          RwaSectionLabel('TOKEN (${tokens.length})'),
          const SizedBox(height: 12),
          for (final token in tokens)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: RwaTokenCard(token: token, fx: fx),
            ),
        ],
        const SizedBox(height: 16),
        RwaFooterNote(updatedAt: detail.lastUpdated, fx: fx),
      ],
    );
  }
}
