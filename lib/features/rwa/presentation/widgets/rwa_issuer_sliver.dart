import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/features/rwa/application/rwa_providers.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_issuer_tile.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_list_error.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_list_skeleton.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';

/// Daftar penerbit (`/rwas/issuers/list`).
class RwaIssuerSliver extends ConsumerWidget {
  const RwaIssuerSliver({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final issuersAsync = ref.watch(rwaIssuersProvider);

    return issuersAsync.when(
      loading: () => const RwaListSkeleton(),
      error: (e, _) => RwaListErrorSliver(
        message: e.toString(),
        onRetry: () => ref.invalidate(rwaIssuersProvider),
      ),
      data: (issuers) {
        if (issuers.isEmpty) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: RwaMessageCard(
                icon: Icons.search_off,
                title: 'Belum ada penerbit',
                body: 'Tarik ke bawah untuk memuat ulang.',
              ),
            ),
          );
        }

        final sorted = [
          ...issuers,
        ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

        return SliverList.builder(
          itemCount: sorted.length,
          itemBuilder: (context, index) => RwaIssuerTile(issuer: sorted[index]),
        );
      },
    );
  }
}
