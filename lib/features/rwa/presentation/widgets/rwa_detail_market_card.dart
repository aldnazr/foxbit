import 'package:material_ui/material_ui.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';

class RwaDetailMarketCard extends StatelessWidget {
  final RwaTokenizedMarketData data;
  final RwaFx fx;

  const RwaDetailMarketCard({super.key, required this.data, required this.fx});

  String _compact(double? value) => value == null ? '--' : fx.compact(value);

  String _full(double? value) => value == null ? '--' : fx.format(value);

  @override
  Widget build(BuildContext context) {
    final capChange = data.marketCapChangePercentage24h;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const RwaSectionLabel('PASAR TOKEN'),
            const SizedBox(height: 12),
            RwaStatRow(
              label: 'Kapitalisasi pasar',
              value: _compact(data.marketCap),
              trailing: capChange == null ? null : RwaPercentText(capChange),
            ),
            const SizedBox(height: 12),
            RwaStatRow(label: 'Volume 24j', value: _compact(data.totalVolume)),
            const SizedBox(height: 12),
            RwaStatRow(label: 'Tertinggi 24j', value: _full(data.high24h)),
            const SizedBox(height: 12),
            RwaStatRow(label: 'Terendah 24j', value: _full(data.low24h)),
          ],
        ),
      ),
    );
  }
}
