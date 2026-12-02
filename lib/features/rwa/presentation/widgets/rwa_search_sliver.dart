import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/application/rwa_providers.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_list_error.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_list_skeleton.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_summary_tile.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';

const _maxSearchResults = 50;

/// Pencarian lokal atas `/rwas/list` (semua RWA, termasuk yang belum
/// ditokenisasi).
class RwaSearchSliver extends ConsumerWidget {
  final String query;
  final String? assetType;

  const RwaSearchSliver({
    super.key,
    required this.query,
    required this.assetType,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listAsync = ref.watch(rwaListProvider);

    return listAsync.when(
      loading: () => const RwaListSkeleton(),
      error: (e, _) => RwaListErrorSliver(
        message: e.toString(),
        onRetry: () => ref.invalidate(rwaListProvider),
      ),
      data: (all) {
        final q = query.trim().toLowerCase();

        bool matches(RwaSummary a) =>
            (assetType == null || a.assetType == assetType) &&
            (a.name.toLowerCase().contains(q) ||
                a.symbol.toLowerCase().contains(q));

        final hits = all.where(matches).toList()
          ..sort((a, b) => _compare(a, b, q));

        if (hits.isEmpty) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: RwaMessageCard(
                icon: Icons.search_off,
                title: 'Tidak ada hasil untuk "${query.trim()}"',
                body: 'Periksa ejaan atau ubah filter jenis aset.',
              ),
            ),
          );
        }

        final shown = hits.take(_maxSearchResults).toList();
        final truncated = hits.length > shown.length;

        return SliverList.builder(
          itemCount: shown.length + (truncated ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == shown.length) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Text(
                  'Menampilkan ${shown.length} dari ${hits.length} hasil. '
                  'Persempit pencarian untuk melihat yang lain.',
                  style: TextStyle(
                    fontSize: 12,
                    color: defaultSecondaryColor(context),
                  ),
                ),
              );
            }
            return RwaSummaryTile(item: shown[index]);
          },
        );
      },
    );
  }
}

int _rank(RwaSummary a, String q) {
  final name = a.name.toLowerCase();
  final symbol = a.symbol.toLowerCase();
  if (name == q || symbol == q) return 0;
  if (name.startsWith(q) || symbol.startsWith(q)) return 1;
  return 2;
}

int _compare(RwaSummary a, RwaSummary b, String q) {
  final byRank = _rank(a, q).compareTo(_rank(b, q));
  if (byRank != 0) return byRank;
  return a.name.toLowerCase().compareTo(b.name.toLowerCase());
}
