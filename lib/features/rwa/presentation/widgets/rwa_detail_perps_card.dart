import 'package:material_ui/material_ui.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';

class RwaDetailPerpsCard extends StatelessWidget {
  final RwaPerpsMarketData perps;
  final RwaFx fx;

  const RwaDetailPerpsCard({super.key, required this.perps, required this.fx});

  @override
  Widget build(BuildContext context) {
    final volume = perps.volume24h;
    final openInterest = perps.openInterest24h;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const RwaSectionLabel('PASAR PERPETUAL'),
            const SizedBox(height: 12),
            if (volume != null)
              RwaStatRow(label: 'Volume 24j', value: fx.compact(volume)),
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
    );
  }
}
