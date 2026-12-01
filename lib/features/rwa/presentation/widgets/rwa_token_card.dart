import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/coin_detail_args.dart';
import 'package:foxbit/shared/models/rwa_models.dart';

/// Satu token yang melacak sebuah RWA atau diterbitkan sebuah penerbit.
/// `token.id` sekaligus ID koin CoinGecko, jadi kartu ini membuka halaman
/// detail koin yang sudah ada.
class RwaTokenCard extends StatefulWidget {
  final RwaToken token;
  final RwaFx fx;

  const RwaTokenCard({super.key, required this.token, required this.fx});

  @override
  State<RwaTokenCard> createState() => _RwaTokenCardState();
}

class _RwaTokenCardState extends State<RwaTokenCard> {
  static const _collapsedCount = 3;

  bool _expanded = false;

  void _openCoin() {
    final token = widget.token;
    context.push(
      '/coin/${Uri.encodeComponent(token.id)}',
      extra: CoinDetailArgs(
        id: token.id,
        name: token.name,
        symbol: token.symbol,
        image: '',
        marketCapRank: null,
      ),
    );
  }

  void _openIssuer(String issuerId) {
    context.push('/rwa/issuers/${Uri.encodeComponent(issuerId)}');
  }

  Future<void> _copy(String address) async {
    await Clipboard.setData(ClipboardData(text: address));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Alamat kontrak disalin')));
  }

  @override
  Widget build(BuildContext context) {
    final token = widget.token;
    final fx = widget.fx;
    final issuer = token.issuerDetails;
    final volume = token.perpsMarketData?.volume24h;
    final openInterest = token.perpsMarketData?.openInterest24h;
    final platforms = [
      for (final e in (token.platforms ?? const <String, String>{}).entries)
        if (e.key.isNotEmpty && e.value.isNotEmpty) e,
    ];
    final visible = _expanded
        ? platforms
        : platforms.take(_collapsedCount).toList();
    final canToggle = platforms.length > _collapsedCount;
    final secondary = defaultSecondaryColor(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: _openCoin,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 16),
              child: Row(
                children: [
                  RwaAvatar(label: token.name, radius: 18),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          token.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          token.symbol.toUpperCase(),
                          style: TextStyle(
                            fontSize: 12,
                            letterSpacing: 0.5,
                            color: secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: secondary),
                ],
              ),
            ),
          ),
          if (issuer != null) ...[
            const Divider(),
            InkWell(
              onTap: () => _openIssuer(issuer.id),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Text(
                      'Penerbit',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        issuer.name,
                        textAlign: TextAlign.end,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(Icons.chevron_right, size: 20, color: secondary),
                  ],
                ),
              ),
            ),
          ],
          if (volume != null || openInterest != null) ...[
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  if (volume != null)
                    RwaStatRow(
                      label: 'Volume perp 24j',
                      value: fx.compact(volume),
                    ),
                  if (volume != null && openInterest != null)
                    const SizedBox(height: 12),
                  if (openInterest != null)
                    RwaStatRow(
                      label: 'Open interest 24j',
                      value: fx.compact(openInterest),
                    ),
                ],
              ),
            ),
          ],
          if (platforms.isNotEmpty) ...[
            const Divider(),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 4),
              child: RwaSectionLabel('JARINGAN DAN KONTRAK'),
            ),
            for (final platform in visible) _platformRow(platform, secondary),
            if (canToggle)
              InkWell(
                onTap: () => setState(() => _expanded = !_expanded),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _expanded
                              ? 'Sembunyikan'
                              : 'Lihat ${platforms.length - visible.length} '
                                    'jaringan lain',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: defaultTitleColor(context),
                          ),
                        ),
                      ),
                      Icon(
                        _expanded ? Icons.expand_less : Icons.expand_more,
                        size: 20,
                        color: secondary,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _platformRow(MapEntry<String, String> platform, Color secondary) {
    final network = rwaHumanize(platform.key);

    return Semantics(
      button: true,
      label: 'Salin alamat kontrak $network',
      excludeSemantics: true,
      onTap: () => _copy(platform.value),
      child: InkWell(
        onTap: () => _copy(platform.value),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  network,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                rwaShortAddress(platform.value),
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.copy_outlined, size: 16, color: secondary),
            ],
          ),
        ),
      ),
    );
  }
}
