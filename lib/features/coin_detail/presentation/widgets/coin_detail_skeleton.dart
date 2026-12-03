import 'package:foxbit/app/design/app_design.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CoinDetailSkeleton extends StatelessWidget {
  const CoinDetailSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      container: true,
      label: 'Memuat detail koin',
      child: Skeletonizer.zone(
        ignoreContainers: true,
        effect: reduceMotion
            ? SolidColorEffect(
                color: AppDesign.surfaceAlt(Theme.of(context).brightness),
              )
            : null,
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          children: const [
            _PriceHeader(),
            SizedBox(height: 16),
            _RangeChips(),
            SizedBox(height: 12),
            _ChartArea(),
            SizedBox(height: 16),
            _MarketChangesCard(),
            SizedBox(height: 16),
            _ConverterFields(),
          ],
        ),
      ),
    );
  }
}

class _PriceHeader extends StatelessWidget {
  const _PriceHeader();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 24,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Bone.text(fontSize: 32, width: 150),
              Bone.text(fontSize: 14, width: 92),
            ],
          ),
        ),
        Bone(width: 88, height: 44, uniRadius: AppDesign.r10),
      ],
    );
  }
}

class _RangeChips extends StatelessWidget {
  const _RangeChips();

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: NeverScrollableScrollPhysics(),
      child: Row(
        spacing: 8,
        children: [
          _RangeChip(width: 48),
          _RangeChip(width: 48),
          _RangeChip(width: 54),
          _RangeChip(width: 50),
          _RangeChip(width: 50),
          _RangeChip(width: 50),
          _RangeChip(width: 48),
        ],
      ),
    );
  }
}

class _RangeChip extends StatelessWidget {
  final double width;

  const _RangeChip({required this.width});

  @override
  Widget build(BuildContext context) {
    return Bone(width: width, height: 36, uniRadius: AppDesign.full);
  }
}

class _ChartArea extends StatelessWidget {
  const _ChartArea();

  @override
  Widget build(BuildContext context) {
    return const Bone(
      width: double.infinity,
      height: 230,
      uniRadius: AppDesign.r16,
    );
  }
}

class _MarketChangesCard extends StatelessWidget {
  const _MarketChangesCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDesign.r10),
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: _MarketChangeCell(labelWidth: 24, valueWidth: 40)),
            Expanded(child: _MarketChangeCell(labelWidth: 18, valueWidth: 36)),
            Expanded(child: _MarketChangeCell(labelWidth: 22, valueWidth: 40)),
            Expanded(child: _MarketChangeCell(labelWidth: 24, valueWidth: 40)),
            Expanded(child: _MarketChangeCell(labelWidth: 24, valueWidth: 40)),
            Expanded(child: _MarketChangeCell(labelWidth: 18, valueWidth: 36)),
          ],
        ),
      ),
    );
  }
}

class _MarketChangeCell extends StatelessWidget {
  final double labelWidth;
  final double valueWidth;

  const _MarketChangeCell({required this.labelWidth, required this.valueWidth});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Bone.text(fontSize: 13, width: labelWidth),
        const SizedBox(height: 16),
        Bone.text(fontSize: 13, width: valueWidth),
      ],
    );
  }
}

class _ConverterFields extends StatelessWidget {
  const _ConverterFields();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: Bone(
            width: double.infinity,
            height: 55,
            uniRadius: AppDesign.r10,
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: Bone(
            width: double.infinity,
            height: 55,
            uniRadius: AppDesign.r10,
          ),
        ),
      ],
    );
  }
}
