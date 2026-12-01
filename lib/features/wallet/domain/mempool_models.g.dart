// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mempool_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MempoolAddressStats _$MempoolAddressStatsFromJson(Map<String, dynamic> json) =>
    _MempoolAddressStats(
      chainStats: json['chain_stats'] == null
          ? const MempoolStats()
          : MempoolStats.fromJson(json['chain_stats'] as Map<String, dynamic>),
      mempoolStats: json['mempool_stats'] == null
          ? const MempoolStats()
          : MempoolStats.fromJson(
              json['mempool_stats'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$MempoolAddressStatsToJson(
  _MempoolAddressStats instance,
) => <String, dynamic>{
  'chain_stats': instance.chainStats,
  'mempool_stats': instance.mempoolStats,
};

_MempoolStats _$MempoolStatsFromJson(Map<String, dynamic> json) =>
    _MempoolStats(
      fundedTxoSum: json['funded_txo_sum'] == null
          ? 0
          : _asInt(json['funded_txo_sum']),
      spentTxoSum: json['spent_txo_sum'] == null
          ? 0
          : _asInt(json['spent_txo_sum']),
    );

Map<String, dynamic> _$MempoolStatsToJson(_MempoolStats instance) =>
    <String, dynamic>{
      'funded_txo_sum': instance.fundedTxoSum,
      'spent_txo_sum': instance.spentTxoSum,
    };

_MempoolTx _$MempoolTxFromJson(Map<String, dynamic> json) => _MempoolTx(
  txid: json['txid'] == null ? '' : _asString(json['txid']),
  vout:
      (json['vout'] as List<dynamic>?)
          ?.map((e) => MempoolVout.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MempoolVout>[],
  vin:
      (json['vin'] as List<dynamic>?)
          ?.map((e) => MempoolVin.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MempoolVin>[],
  status: json['status'] == null
      ? const MempoolTxStatus()
      : MempoolTxStatus.fromJson(json['status'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MempoolTxToJson(_MempoolTx instance) =>
    <String, dynamic>{
      'txid': instance.txid,
      'vout': instance.vout,
      'vin': instance.vin,
      'status': instance.status,
    };

_MempoolTxStatus _$MempoolTxStatusFromJson(Map<String, dynamic> json) =>
    _MempoolTxStatus(
      confirmed: json['confirmed'] as bool? ?? false,
      blockTime: _asNullableInt(json['block_time']),
    );

Map<String, dynamic> _$MempoolTxStatusToJson(_MempoolTxStatus instance) =>
    <String, dynamic>{
      'confirmed': instance.confirmed,
      'block_time': instance.blockTime,
    };

_MempoolVout _$MempoolVoutFromJson(Map<String, dynamic> json) => _MempoolVout(
  scriptpubkeyAddress: json['scriptpubkey_address'] as String?,
  value: json['value'] == null ? 0 : _asInt(json['value']),
);

Map<String, dynamic> _$MempoolVoutToJson(_MempoolVout instance) =>
    <String, dynamic>{
      'scriptpubkey_address': instance.scriptpubkeyAddress,
      'value': instance.value,
    };

_MempoolVin _$MempoolVinFromJson(Map<String, dynamic> json) => _MempoolVin(
  prevout: json['prevout'] == null
      ? null
      : MempoolPrevout.fromJson(json['prevout'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MempoolVinToJson(_MempoolVin instance) =>
    <String, dynamic>{'prevout': instance.prevout};

_MempoolPrevout _$MempoolPrevoutFromJson(Map<String, dynamic> json) =>
    _MempoolPrevout(
      scriptpubkeyAddress: json['scriptpubkey_address'] as String?,
      value: json['value'] == null ? 0 : _asInt(json['value']),
    );

Map<String, dynamic> _$MempoolPrevoutToJson(_MempoolPrevout instance) =>
    <String, dynamic>{
      'scriptpubkey_address': instance.scriptpubkeyAddress,
      'value': instance.value,
    };
