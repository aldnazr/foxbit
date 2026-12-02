import 'package:material_ui/material_ui.dart';
import 'package:foxbit/features/rwa/application/rwa_providers.dart';

class RwaListFooter extends StatelessWidget {
  final RwaMarketsState state;
  final VoidCallback onRetry;

  const RwaListFooter({super.key, required this.state, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    if (state.isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (state.loadMoreFailed) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Center(
          child: TextButton(
            onPressed: onRetry,
            child: const Text('Gagal memuat lanjutan. Ketuk untuk coba lagi'),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
