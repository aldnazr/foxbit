import 'package:dio/dio.dart';
import 'package:foxbit/core/network/dio_error_mapper.dart';
import 'package:foxbit/data/api/endpoint.dart';
import 'package:foxbit/features/wallet/domain/mempool_models.dart';
import 'package:foxbit/features/wallet/domain/wallet_models.dart';

class MempoolSource(final Dio dio) {
  Future<double> fetchBalance(String address) async {
    try {
      final res = await dio.get(Endpoint.mempoolAddress(address));
      final data = MempoolAddressStats.fromJson(_asMap(res.data));
      final sats =
          (data.chainStats.fundedTxoSum - data.chainStats.spentTxoSum) +
          (data.mempoolStats.fundedTxoSum - data.mempoolStats.spentTxoSum);
      return sats / 1e8;
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<List<WalletTx>> fetchTxs(String address) async {
    try {
      final res = await dio.get(Endpoint.mempoolTxs(address));
      final list = res.data is List ? (res.data as List) : <dynamic>[];
      final txs = <WalletTx>[];
      for (final raw in list.take(20)) {
        if (raw is! Map) continue;
        final tx = MempoolTx.fromJson(Map<String, dynamic>.from(raw));
        final received = tx.vout
            .where((out) => out.scriptpubkeyAddress == address)
            .fold<int>(0, (sum, out) => sum + out.value);
        final spent = tx.vin
            .where((input) => input.prevout?.scriptpubkeyAddress == address)
            .fold<int>(0, (sum, input) => sum + (input.prevout?.value ?? 0));
        final net = received - spent;
        txs.add(
          WalletTx(
            id: tx.txid,
            time: tx.status.blockTime != null
                ? DateTime.fromMillisecondsSinceEpoch(
                    tx.status.blockTime! * 1000,
                  )
                : null,
            isIn: net >= 0,
            amountCoin: net.abs() / 1e8,
            confirmed: tx.status.confirmed,
          ),
        );
      }
      return txs;
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Map<String, dynamic> _asMap(dynamic data) {
    return data is Map ? Map<String, dynamic>.from(data) : <String, dynamic>{};
  }
}
