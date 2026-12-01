import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/application/rwa_providers.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_token_card.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';
import 'package:foxbit/shared/widgets/default_appbar.dart';
import 'package:foxbit/shared/widgets/error_handler.dart';

class RwaIssuerDetailPage extends ConsumerWidget {
  final String id;

  const RwaIssuerDetailPage({super.key, required this.id});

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
      appBar: DefaultAppbar(title: issuerAsync.value?.name ?? 'Penerbit RWA'),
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

class _IssuerBody extends StatelessWidget {
  final RwaIssuerDetail issuer;
  final RwaFx fx;

  const _IssuerBody({required this.issuer, required this.fx});

  /// API hanya memberi perubahan market cap dalam USD, bukan persen.
  /// Persen dihitung terhadap nilai 24 jam lalu.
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
        Row(
          children: [
            RwaAvatar(
              label: issuer.name,
              imageUrl: issuer.image?.small,
              radius: 26,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    issuer.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Penerbit RWA',
                    style: TextStyle(
                      fontSize: 13,
                      color: defaultSecondaryColor(context),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const RwaSectionLabel('PASAR TOKEN TERBITAN'),
                const SizedBox(height: 12),
                RwaStatRow(
                  label: 'Kapitalisasi pasar',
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
