import 'dart:async';

import 'package:dio/dio.dart';
import 'package:foxbit/core/config/env.dart';
import 'package:foxbit/core/error/app_failure.dart';
import 'package:foxbit/core/network/dio_error_mapper.dart';
import 'package:foxbit/data/api/endpoint.dart';
import 'package:foxbit/features/wallet/domain/etherscan_models.dart';
import 'package:foxbit/features/wallet/domain/wallet_models.dart';

class EtherscanSource {
  final Dio dio;
  EtherscanSource(this.dio);

  Future<double> fetchBalance(String address) async {
    if (!Env.hasEtherscanKey) {
      throw const AppFailure('API key Etherscan belum dikonfigurasi');
    }
    try {
      final res = await dio.get(Endpoint.etherscanBalance(address));
      final data = EtherscanBalanceResponse.fromJson(_asMap(res.data));
      if (data.status == '1') {
        final wei = BigInt.tryParse(data.result) ?? BigInt.zero;
        return wei.toDouble() / 1e18;
      }
      throw AppFailure(
        data.result.isNotEmpty
            ? data.result
            : data.message.isNotEmpty
            ? data.message
            : 'Gagal memuat saldo',
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<List<WalletTx>> fetchTxs(String address) async {
    if (!Env.hasEtherscanKey) {
      throw const AppFailure('API key Etherscan belum dikonfigurasi');
    }
    int attempts = 0;
    while (true) {
      try {
        final res = await dio.get(Endpoint.etherscanTxs(address));
        return _parseTxs(
          EtherscanTxListResponse.fromJson(_asMap(res.data)),
          address,
        );
      } catch (e) {
        final af = mapDioError(e);
        final lower = af.message.toLowerCase();
        if (attempts == 0 &&
            (lower.contains('rate limit') || lower.contains('max rate'))) {
          attempts++;
          await Future.delayed(const Duration(seconds: 1));
          continue;
        }
        throw af;
      }
    }
  }

  Map<String, dynamic> _asMap(dynamic data) {
    return data is Map ? Map<String, dynamic>.from(data) : <String, dynamic>{};
  }

  List<WalletTx> _parseTxs(EtherscanTxListResponse data, String address) {
    if (data.status == '1') {
      final addrLower = address.toLowerCase();
      return data.result.txs.map((tx) {
        final isIn = tx.to.toLowerCase() == addrLower;
        final wei = BigInt.tryParse(tx.value) ?? BigInt.zero;
        final time = tx.timeStamp > 0
            ? DateTime.fromMillisecondsSinceEpoch(tx.timeStamp * 1000)
            : null;
        return WalletTx(
          id: tx.hash,
          time: time,
          isIn: isIn,
          amountCoin: wei.toDouble() / 1e18,
          confirmed: tx.isError != '1',
        );
      }).toList();
    }
    if (data.message.toLowerCase().contains('no transactions')) {
      return [];
    }
    final lower = '${data.result.error} ${data.message}'.toLowerCase();
    if (lower.contains('rate limit') || lower.contains('max rate')) {
      throw const AppFailure('Terlalu banyak permintaan, coba lagi sebentar');
    }
    throw AppFailure(
      data.result.error.isNotEmpty
          ? data.result.error
          : (data.message.isNotEmpty ? data.message : 'Gagal memuat transaksi'),
    );
  }
}
