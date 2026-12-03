import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foxbit/shared/widgets/asset_detail_header.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/features/rwa/application/rwa_providers.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_token_card.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';
import 'package:foxbit/shared/widgets/default_appbar.dart';
import 'package:foxbit/shared/widgets/error_handler.dart';

class const RwaIssuerDetailPage({super.key, required final String id})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final issuerAsync = ref.watch(rwaIssuerDetailProvider(id));
    final fx = ref.watch(rwaFxProvider).value;

    Future<void> refresh() async {
      ref.invalidate(rwaIssuerDetailProvider(id));
      await ref
          .read(rwaIssuerDetailProvider(id).future)
          .then<void>((_) {}, onError: (_) {});
    }

    return Scaffold(
      appBar: DefaultAppbar(
        titleWidget: AssetDetailHeader(
          image: issuerAsync.value?.image?.small ?? '',
          symbol: issuerAsync.value?.name ?? '',
          loading: issuerAsync.value == null && issuerAsync.isLoading,
        ),
      ),
      body: issuerAsync.when(
        loading: () => const RwaPageSkeleton(),
        error: (e, _) => ErrorHandler(
          errorText: e.toString(),
          onPressed: () => ref.invalidate(rwaIssuerDetailProvider(id)),
        ),
        data: (issuer) => fx == null
            ? const RwaPageSkeleton()
            : RefreshIndicator(
                onRefresh: refresh,
                child: _IssuerBody(issuer: issuer, fx: fx),
              ),
      ),
    );
  }
}

class const _IssuerBody({
  required final RwaIssuerDetail issuer,
  required final RwaFx fx,
}) extends StatelessWidget {
  double? _changePercent() {
    final cap = issuer.marketCap;
    final change = issuer.marketCapChange24h;
    if (cap == null || change == null) return null;
    final previous = cap - change;
    if (previous <= 0) return null;
    return change / previous * 100;
  }

  @override
  Widget build(BuildContext context) {
    final tokens = issuer.tokens ?? const <RwaToken>[];
    final cap = issuer.marketCap;
    final volume = issuer.volume24h;
    final percent = _changePercent();

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        MediaQuery.viewPaddingOf(context).bottom + 24,
      ),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const RwaSectionLabel('PASAR TOKEN TERBITAN'),
                const SizedBox(height: 12),
                RwaStatRow(
                  label: 'Kapitalisasi pasar/24J',
                  value: cap == null ? '--' : fx.compact(cap),
                  trailing: percent == null ? null : RwaPercentText(percent),
                ),
                const SizedBox(height: 12),
                RwaStatRow(
                  label: 'Volume 24j',
                  value: volume == null ? '--' : fx.compact(volume),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        if (tokens.isEmpty)
          const RwaMessageCard(
            icon: Icons.search_off,
            title: 'Belum ada token',
            body: 'CoinGecko belum mencantumkan token untuk penerbit ini.',
          )
        else ...[
          RwaSectionLabel('TOKEN DITERBITKAN (${tokens.length})'),
          const SizedBox(height: 12),
          for (final token in tokens)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: RwaTokenCard(token: token, fx: fx),
            ),
        ],
        const SizedBox(height: 16),
        RwaFooterNote(updatedAt: issuer.updatedAt, fx: fx),
      ],
    );
  }
}
