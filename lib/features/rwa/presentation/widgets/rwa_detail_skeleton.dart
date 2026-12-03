import 'package:foxbit/app/design/app_design.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Kerangka pemuatan halaman detail RWA. Susunannya mengikuti isi halaman
/// sebenarnya: grafik, pasar token, perubahan harga, lalu daftar token.
class RwaDetailSkeleton extends StatelessWidget {
  const RwaDetailSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      container: true,
      label: 'Memuat detail RWA',
      child: Skeletonizer.zone(
        effect: reduceMotion
            ? SolidColorEffect(
                color: AppDesign.surfaceAlt(Theme.of(context).brightness),
              )
            : null,
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            20,
            8,
            20,
            MediaQuery.viewPaddingOf(context).bottom + 24,
          ),
          children: const [
            _ChartCard(),
            SizedBox(height: 12),
            _MarketCard(),
            SizedBox(height: 12),
            _ChangesCard(),
            SizedBox(height: 24),
            Bone.text(fontSize: 11, width: 88),
            SizedBox(height: 12),
            _TokenCard(),
            SizedBox(height: 8),
            _TokenCard(),
            SizedBox(height: 16),
            Center(child: Bone.text(fontSize: 11, width: 220)),
          ],
        ),
      ),
    );
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Bone.text(fontSize: 11, width: 118),
            SizedBox(height: 16),
            Bone(width: double.infinity, height: 120, uniRadius: AppDesign.r16),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [_Extreme(), _Extreme(alignEnd: true)],
            ),
          ],
        ),
      ),
    );
  }
}

class _Extreme extends StatelessWidget {
  final bool alignEnd;

  const _Extreme({this.alignEnd = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: const [
        Bone.text(fontSize: 11, width: 54),
        SizedBox(height: 2),
        Bone.text(fontSize: 14, width: 84),
      ],
    );
  }
}

class _MarketCard extends StatelessWidget {
  const _MarketCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Bone.text(fontSize: 11, width: 72),
            SizedBox(height: 12),
            _StatRow(labelWidth: 112, valueWidth: 64, showTrailing: true),
            SizedBox(height: 12),
            _StatRow(labelWidth: 78, valueWidth: 56),
            SizedBox(height: 12),
            _StatRow(labelWidth: 92, valueWidth: 72),
            SizedBox(height: 12),
            _StatRow(labelWidth: 92, valueWidth: 72),
          ],
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final double labelWidth;
  final double valueWidth;
  final bool showTrailing;

  const _StatRow({
    required this.labelWidth,
    required this.valueWidth,
    this.showTrailing = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Bone.text(fontSize: 14, width: labelWidth),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Bone.text(fontSize: 14, width: valueWidth),
            if (showTrailing) ...[
              const SizedBox(width: 8),
              const Bone.text(fontSize: 13, width: 48),
            ],
          ],
        ),
      ],
    );
  }
}

class _ChangesCard extends StatelessWidget {
  const _ChangesCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Bone.text(fontSize: 11, width: 108),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _ChangeCell()),
                SizedBox(width: 12),
                Expanded(child: _ChangeCell()),
                SizedBox(width: 12),
                Expanded(child: _ChangeCell()),
                SizedBox(width: 12),
                Expanded(child: _ChangeCell()),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _ChangeCell()),
                SizedBox(width: 12),
                Expanded(child: _ChangeCell()),
                SizedBox(width: 12),
                Expanded(child: _ChangeCell()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ChangeCell extends StatelessWidget {
  const _ChangeCell();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Bone.text(fontSize: 11, width: 24),
        SizedBox(height: 4),
        Bone.text(fontSize: 13, width: 48),
      ],
    );
  }
}

class _TokenCard extends StatelessWidget {
  const _TokenCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 16, 12, 16),
        child: Row(
          children: [
            Bone.circle(size: 36),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Bone.text(fontSize: 14, width: 120),
                  SizedBox(height: 2),
                  Bone.text(fontSize: 12, width: 48),
                ],
              ),
            ),
            Bone.icon(size: 24),
          ],
        ),
      ),
    );
  }
}
