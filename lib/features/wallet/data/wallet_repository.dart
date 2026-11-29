import 'package:foxbit/core/storage/hive_manager.dart';
import 'package:foxbit/features/wallet/domain/watched_wallet.dart';

class WalletRepository {
  static const String _walletsKey = 'wallets';

  Future<List<WatchedWallet>> load() async {
    final stored = await HiveManager.readMapList(
      HiveManager.walletsBox,
      _walletsKey,
    );
    return stored.map(WatchedWallet.fromJson).toList();
  }

  Future<void> save(List<WatchedWallet> wallets) {
    final payload = wallets.map((wallet) => wallet.toJson()).toList();
    return HiveManager.writeMapList(
      HiveManager.walletsBox,
      _walletsKey,
      payload,
    );
  }
}
