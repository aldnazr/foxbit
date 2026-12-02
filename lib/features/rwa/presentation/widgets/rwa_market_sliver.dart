import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/features/rwa/application/rwa_providers.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_list_error.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_list_footer.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_list_skeleton.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_market_tile.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';

/// Pasar RWA (`/rwas/markets`) dengan paginasi otomatis.
class RwaMarketSliver extends ConsumerWidget {
  final String? assetType;

  const RwaMarketSliver({super.key, required this.assetType});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = rwaMarketsControllerProvider(assetType);
    final marketsAsync = ref.watch(provider);
    final notifier = ref.read(provider.notifier);
    final fx = ref.watch(rwaFxProvider).value;

    return marketsAsync.when(
      loading: () => const RwaListSkeleton(),
      error: (e, _) => RwaListErrorSliver(
        message: e.toString(),
        onRetry: () => ref.invalidate(provider),
      ),
      data: (state) {
        if (fx == null) return const RwaListSkeleton();

        final items = state.items;
        if (items.isEmpty) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: RwaMessageCard(
                icon: Icons.search_off,
                title: 'Belum ada aset untuk filter ini',
                body: 'Pilih jenis aset lain atau tampilkan semua.',
                actionLabel: assetType == null ? null : 'Tampilkan semua',
                onAction: assetType == null
                    ? null
                    : () => ref
                          .read(rwaFilterProvider.notifier)
                          .setAssetType(null),
              ),
            ),
          );
        }

        return SliverList.builder(
          itemCount: items.length + 1,
          itemBuilder: (context, index) {
            if (index == items.length) {
              return RwaListFooter(
                state: state,
                onRetry: notifier.fetchNextPage,
              );
            }

            final nearEnd = index >= items.length - 6;
            if (nearEnd &&
                state.hasMore &&
                !state.isLoadingMore &&
                !state.loadMoreFailed) {
              Future.microtask(notifier.fetchNextPage);
            }
            return RwaMarketTile(item: items[index], fx: fx);
          },
        );
      },
    );
  }
}
