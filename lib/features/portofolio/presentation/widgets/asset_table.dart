import 'package:flutter_svg/svg.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/shared/models/market_model.dart';
import 'package:foxbit/shared/models/portofolio_model.dart';
import 'package:foxbit/shared/widgets/coin_price_column.dart';
import 'package:foxbit/shared/widgets/null_text.dart';
import 'package:foxbit/shared/widgets/press_dim.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

const _spaceSize = 14.0;
const _rowPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 12);
const _minRowHeight = 0.0;

enum AssetSortField { name, price, marketCap }

class const AssetTable({
  super.key,
  required final List<PortofolioModel> items,
  required final Map<String, MarketModel> markets,
  required final DisplayCurrency currency,
  required final bool marketReady,
  required final bool marketLoading,
  required final ValueChanged<PortofolioModel> onCoinTap,
}) extends StatefulWidget {
  @override
  State<AssetTable> createState() => _AssetTableState();
}

class _AssetTableState extends State<AssetTable> {
  AssetSortField? _field;
  bool _ascending = true;

  bool _enabled(AssetSortField field) => field == .name || widget.marketReady;

  void _onSort(AssetSortField field) {
    if (!_enabled(field)) return;

    setState(() {
      if (_field == field) {
        _ascending = !_ascending;
      } else {
        _field = field;
        _ascending = field == .name;
      }
    });
  }

  int _compareName(PortofolioModel a, PortofolioModel b) {
    final byName = a.name.toLowerCase().compareTo(b.name.toLowerCase());
    if (byName != 0) return byName;
    return a.symbol.toLowerCase().compareTo(b.symbol.toLowerCase());
  }

  int _compareNumber(num? a, num? b, bool ascending) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    final result = a.compareTo(b);
    return ascending ? result : -result;
  }

  int _compare(
    PortofolioModel a,
    PortofolioModel b,
    AssetSortField field,
    bool ascending,
  ) {
    switch (field) {
      case .name:
        final result = _compareName(a, b);
        return ascending ? result : -result;
      case .price:
        final result = _compareNumber(
          widget.markets[a.id]?.currentPrice,
          widget.markets[b.id]?.currentPrice,
          ascending,
        );
        return result != 0 ? result : _compareName(a, b);
      case .marketCap:
        final result = _compareNumber(
          widget.markets[a.id]?.marketCap,
          widget.markets[b.id]?.marketCap,
          ascending,
        );
        return result != 0 ? result : _compareName(a, b);
    }
  }

  List<PortofolioModel> get _ordered {
    final field = _field;
    if (field == null) return widget.items;
    if (!widget.marketReady && field != .name) {
      return widget.items;
    }

    final list = [...widget.items];
    list.sort((a, b) => _compare(a, b, field, _ascending));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final items = _ordered;
    final table = Column(
      children: [
        _AssetTableHeader(
          activeField: _field,
          ascending: _ascending,
          marketReady: widget.marketReady,
          onSort: _onSort,
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: items.length,
          itemBuilder: (context, index) => _AssetRow(
            key: ValueKey(items[index].id),
            item: items[index],
            market: widget.markets[items[index].id],
            currency: widget.currency,
            marketLoading: widget.marketLoading,
            onTap: widget.onCoinTap,
          ),
          separatorBuilder: (context, index) => Divider(
            height: 1,
            thickness: 1,
            color: Theme.of(context).dividerColor,
          ),
        ),
      ],
    );

    if (!widget.marketLoading) return table;
    return _SkeletonZone(label: 'Memuat harga portofolio', child: table);
  }
}

class const _AssetTableHeader({
  required final AssetSortField? activeField,
  required final bool ascending,
  required final bool marketReady,
  required final ValueChanged<AssetSortField> onSort,
}) extends StatelessWidget {
  bool _enabled(AssetSortField field) => field == .name || marketReady;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const .symmetric(horizontal: 20),
          child: SizedBox(
            height: 38,
            child: Row(
              children: [
                Expanded(
                  child: _HeaderCell(
                    label: 'Aset',
                    field: .name,
                    activeField: activeField,
                    ascending: ascending,
                    enabled: _enabled(.name),
                    onSort: onSort,
                    alignRight: false,
                  ),
                ),
                Expanded(
                  child: _HeaderCell(
                    label: 'Harga / 24H',
                    field: .price,
                    activeField: activeField,
                    ascending: ascending,
                    enabled: _enabled(.price),
                    onSort: onSort,
                  ),
                ),
                const SizedBox(width: _spaceSize),
                Expanded(
                  child: _HeaderCell(
                    label: 'Kapitalisasi Pasar',
                    field: .marketCap,
                    activeField: activeField,
                    ascending: ascending,
                    enabled: _enabled(.marketCap),
                    onSort: onSort,
                  ),
                ),
              ],
            ),
          ),
        ),
        Divider(height: 1, thickness: 1, color: Theme.of(context).dividerColor),
      ],
    );
  }
}

class const _HeaderCell({
  required final String label,
  required final AssetSortField field,
  required final AssetSortField? activeField,
  required final bool ascending,
  required final bool enabled,
  required final ValueChanged<AssetSortField> onSort,
  final bool alignRight = true,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isActive = activeField == field;
    final showIcon = isActive && enabled;
    final labelColor = isActive
        ? defaultTitleColor(context)
        : defaultSecondaryColor(context);
    final semanticLabel = enabled
        ? 'Urutkan $label${isActive ? (ascending ? ', menaik' : ', menurun') : ''}'
        : '$label, data pasar belum siap';

    return PressDim(
      onTap: enabled ? () => onSort(field) : null,
      semanticLabel: semanticLabel,
      child: SizedBox(
        height: 48,
        child: Align(
          alignment: alignRight ? Alignment.centerRight : Alignment.centerLeft,
          child: Row(
            mainAxisSize: .min,
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    softWrap: false,
                    style: .new(
                      fontSize: 12,
                      fontWeight: .w600,
                      letterSpacing: 0.2,
                      color: labelColor,
                    ),
                  ),
                ),
              ),
              if (showIcon) ...[
                const SizedBox(width: 4),
                SvgPicture.asset(
                  ascending
                      ? 'assets/icons/trend_up.svg'
                      : 'assets/icons/trend_down.svg',
                  width: 14,
                  height: 14,
                  colorFilter: ColorFilter.mode(
                    appAccentColor(context),
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class const _AssetRow({
  super.key,
  required final PortofolioModel item,
  required final MarketModel? market,
  required final DisplayCurrency currency,
  required final bool marketLoading,
  required final ValueChanged<PortofolioModel> onTap,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PressDim(
      onTap: () => onTap(item),
      semanticLabel: '${item.name}, ${item.symbol.toUpperCase()}',
      child: Padding(
        padding: _rowPadding,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: _minRowHeight),
          child: Row(
            children: [
              Expanded(flex: 1, child: _AssetCell(item: item)),
              Expanded(flex: 1, child: _priceCell(context)),
              const SizedBox(width: _spaceSize),
              Expanded(flex: 1, child: _capCell(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _priceCell(BuildContext context) {
    if (marketLoading) {
      return const Align(
        alignment: Alignment.centerRight,
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .end,
          children: [
            Bone(width: 62, height: 12, uniRadius: 4),
            SizedBox(height: 4),
            Bone(width: 42, height: 9, uniRadius: 4),
          ],
        ),
      );
    }

    final price = market?.currentPrice;
    if (price == null) {
      return const Align(alignment: Alignment.centerRight, child: NullText());
    }

    return Align(
      alignment: Alignment.centerRight,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerRight,
        child: CoinPriceColumn(
          price: price,
          priceChangePercentage24h: market?.priceChangePercentage24h,
          currency: currency,
          fontSize: 12.5,
          iconSize: 12.5,
          fontWeight: .w600,
          letterSpacing: -0.2,
          spacing: 0.4,
        ),
      ),
    );
  }

  Widget _capCell(BuildContext context) {
    if (marketLoading) {
      return const Align(
        alignment: Alignment.centerRight,
        child: Bone(width: 64, height: 12, uniRadius: 4),
      );
    }

    final marketCap = market?.marketCap;
    if (marketCap == null) {
      return const Align(alignment: Alignment.centerRight, child: NullText());
    }

    return Align(
      alignment: Alignment.centerRight,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerRight,
        child: Text(
          Formatter.formatCompactCurrency(marketCap, currency),
          maxLines: 1,
          softWrap: false,
          style: .new(
            fontSize: 14,
            fontWeight: .w600,
            letterSpacing: -0.6,
            fontFeatures: const [FontFeature.tabularFigures()],
            color: defaultTitleColor(context),
          ),
        ),
      ),
    );
  }
}

class const _AssetCell({required final PortofolioModel item})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 14,
          foregroundImage: NetworkImage(
            item.image.replaceAll('/small_2x', 'small'),
          ),
          backgroundColor: Colors.transparent,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            spacing: 1.8,
            children: [
              Text(
                item.name,
                maxLines: 1,
                overflow: .fade,
                style: .new(
                  fontSize: 14,
                  height: 1.2,
                  fontWeight: .w600,
                  color: defaultTitleColor(context),
                ),
              ),
              Text(
                item.symbol.toUpperCase(),
                maxLines: 1,
                overflow: .ellipsis,
                style: .new(
                  fontSize: 12,
                  height: 1.2,
                  fontWeight: .w500,
                  letterSpacing: 0.4,
                  color: defaultSecondaryColor(context),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class const AssetTableSkeleton({super.key}) extends StatelessWidget {
  static const _rowCount = 8;

  @override
  Widget build(BuildContext context) {
    return _SkeletonZone(
      label: 'Memuat portofolio',
      child: Column(
        children: [
          Padding(
            padding: const .symmetric(horizontal: 20),
            child: SizedBox(
              height: 48,
              child: Row(
                children: const [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Bone(width: 36, height: 10, uniRadius: 4),
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Bone(width: 62, height: 10, uniRadius: 4),
                    ),
                  ),
                  SizedBox(width: _spaceSize),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Bone(width: 72, height: 10, uniRadius: 4),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: Theme.of(context).dividerColor,
          ),
          for (var i = 0; i < _rowCount; i++) ...[
            const _SkeletonRow(),
            if (i < _rowCount - 1)
              Divider(
                height: 1,
                thickness: 1,
                color: Theme.of(context).dividerColor,
              ),
          ],
        ],
      ),
    );
  }
}

class const _SkeletonRow() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: _rowPadding,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: _minRowHeight),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  const Bone.circle(size: 28),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisSize: .min,
                      crossAxisAlignment: .start,
                      children: const [
                        Bone(width: 72, height: 12, uniRadius: 4),
                        SizedBox(height: 4),
                        Bone(width: 40, height: 9, uniRadius: 4),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .end,
                  children: [
                    Bone(width: 62, height: 12, uniRadius: 4),
                    SizedBox(height: 4),
                    Bone(width: 42, height: 9, uniRadius: 4),
                  ],
                ),
              ),
            ),
            const SizedBox(width: _spaceSize),
            const Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Bone(width: 64, height: 12, uniRadius: 4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class const _SkeletonZone({
  required final String label,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      container: true,
      label: label,
      child: Skeletonizer.zone(
        effect: reduceMotion
            ? SolidColorEffect(
                color: AppDesign.surfaceAlt(Theme.of(context).brightness),
              )
            : null,
        child: child,
      ),
    );
  }
}
