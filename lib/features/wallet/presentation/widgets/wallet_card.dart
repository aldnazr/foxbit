import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/core/utils/util.dart';

import 'package:foxbit/features/settings/application/currency_controller.dart';
import 'package:foxbit/features/wallet/domain/wallet_models.dart';
import 'package:foxbit/features/wallet/domain/watched_wallet.dart';
import 'package:foxbit/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:foxbit/features/wallet/presentation/widgets/rename_wallet_sheet.dart';
import 'package:foxbit/features/wallet/presentation/widgets/wallet_delete_dialog.dart';
import 'package:foxbit/shared/widgets/press_dim.dart';

class const WalletCard({super.key, required final WatchedWallet wallet})
    extends ConsumerWidget {
  String _shortAddress(String addr) {
    if (addr.length <= 12) return addr;
    return '${addr.substring(0, 6)}…${addr.substring(addr.length - 4)}';
  }

  String get _displayLabel =>
      wallet.label.isEmpty ? wallet.chain.label : wallet.label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currency = ref.watch(currencyControllerProvider);
    final balanceAsync = ref.watch(walletBalanceProvider(wallet.id));
    final fiatAsync = ref.watch(fiatPricesProvider);
    final fiat = fiatAsync.asData?.value;
    final price = wallet.chain == Chain.btc
        ? (currency == DisplayCurrency.idr ? fiat?.btcIdr : fiat?.btcUsd)
        : (currency == DisplayCurrency.idr ? fiat?.ethIdr : fiat?.ethUsd);

    final compact = MediaQuery.sizeOf(context).width <= 340;
    final markSize = compact ? 32.0 : 40.0;
    final markGap = compact ? 8.0 : 12.0;

    return Card(
      child: PressDim(
        onTap: () => context.push('/wallet/${wallet.id}'),
        borderRadius: BorderRadius.circular(AppDesign.r24),
        semanticLabel: 'Buka wallet $_displayLabel',
        child: ListTile(
          contentPadding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
          horizontalTitleGap: markGap,
          minLeadingWidth: markSize,
          minTileHeight: 0,
          titleTextStyle: DefaultTextStyle.of(context).style,
          subtitleTextStyle: DefaultTextStyle.of(context).style,
          leading: _chainMark(context, markSize),
          title: Text(
            _displayLabel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 15,
              fontWeight: .w700,
              letterSpacing: -0.1,
              color: defaultTitleColor(context),
            ),
          ),
          subtitle: Text(
            _shortAddress(wallet.address),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontFeatures: const [FontFeature.tabularFigures()],
              color: defaultSecondaryColor(context),
            ),
          ),
          trailing: Row(
            mainAxisSize: .min,
            mainAxisAlignment: .end,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 100),
                child: _value(context, balanceAsync, price, currency),
              ),
              _menu(context, ref),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chainMark(BuildContext context, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: defaultContainer(context),
        borderRadius: BorderRadius.circular(AppDesign.r16),
        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: Center(
        child: SvgPicture.asset(
          wallet.chain == Chain.btc
              ? 'assets/icons/bitcoin.svg'
              : 'assets/icons/ethereum.svg',
          width: 20,
          height: 20,
          colorFilter: ColorFilter.mode(
            defaultSecondaryColor(context),
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }

  Widget _value(
    BuildContext context,
    AsyncValue<WalletBalance> balanceAsync,
    double? price,
    DisplayCurrency currency,
  ) {
    return balanceAsync.when(
      loading: () => const SizedBox(
        height: 32,
        child: Center(
          child: SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      ),
      error: (e, _) => Tooltip(
        message: e.toString(),
        child: Text(
          'Gagal memuat saldo',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.end,
          style: TextStyle(fontSize: 11, color: negativeColor(context)),
        ),
      ),
      data: (b) {
        final fiatValue = b.coinAmount * (price ?? 0);
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${b.coinAmount.toStringAsFixed(6)} ${wallet.chain.label}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 13,
                fontWeight: .w700,
                letterSpacing: -0.4,
                fontFeatures: const [FontFeature.tabularFigures()],
                color: defaultTitleColor(context),
              ),
            ),
            if ((price ?? 0) > 0) ...[
              const SizedBox(height: 2),
              Text(
                fiatValue >= 1
                    ? Formatter.formatCompactCurrency(fiatValue, currency)
                    : Formatter.formatCurrency(fiatValue, currency: currency),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: 11,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: defaultSecondaryColor(context),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _menu(BuildContext context, WidgetRef ref) {
    final negative = negativeColor(context);

    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_horiz),
      iconSize: 20,
      padding: const EdgeInsets.all(12),
      tooltip: 'Aksi wallet',
      onSelected: (value) async {
        if (value == 'rename') {
          final renamed = await showRenameWalletSheet(context, wallet);
          if (!context.mounted) return;
          if (renamed == true) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Nama wallet diperbarui.')),
            );
          }
        } else if (value == 'delete') {
          final confirmed = await confirmDeleteWallet(context);
          if (!context.mounted || !confirmed) return;
          await ref.read(walletsControllerProvider.notifier).remove(wallet.id);
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem<String>(
          value: 'rename',
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6.0),
            child: Row(
              children: const [
                Icon(Icons.edit_outlined, size: 20),
                SizedBox(width: 12),
                Text('Ubah nama'),
              ],
            ),
          ),
        ),
        PopupMenuItem<String>(
          value: 'delete',
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6.0),
            child: Row(
              children: [
                Icon(Icons.delete_outline, size: 20, color: negative),
                const SizedBox(width: 12),
                Text('Hapus', style: TextStyle(color: negative)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
