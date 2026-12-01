import 'package:freezed_annotation/freezed_annotation.dart';

part 'mempool_models.freezed.dart';
part 'mempool_models.g.dart';

String _asString(dynamic value) => value?.toString() ?? '';

int _asInt(dynamic value) {
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

int? _asNullableInt(dynamic value) {
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

@freezed
abstract class MempoolAddressStats with _$MempoolAddressStats {
  const factory MempoolAddressStats({
    @JsonKey(name: 'chain_stats')
    @Default(MempoolStats())
    MempoolStats chainStats,
    @JsonKey(name: 'mempool_stats')
    @Default(MempoolStats())
    MempoolStats mempoolStats,
  }) = _MempoolAddressStats;

  factory MempoolAddressStats.fromJson(Map<String, dynamic> json) =>
      _$MempoolAddressStatsFromJson(json);
}

@freezed
abstract class MempoolStats with _$MempoolStats {
  const factory MempoolStats({
    @JsonKey(name: 'funded_txo_sum', fromJson: _asInt)
    @Default(0)
    int fundedTxoSum,
    @JsonKey(name: 'spent_txo_sum', fromJson: _asInt)
    @Default(0)
    int spentTxoSum,
  }) = _MempoolStats;

  factory MempoolStats.fromJson(Map<String, dynamic> json) =>
      _$MempoolStatsFromJson(json);
}

@freezed
abstract class MempoolTx with _$MempoolTx {
  const factory MempoolTx({
    @JsonKey(fromJson: _asString) @Default('') String txid,
    @Default(<MempoolVout>[]) List<MempoolVout> vout,
    @Default(<MempoolVin>[]) List<MempoolVin> vin,
    @Default(MempoolTxStatus()) MempoolTxStatus status,
  }) = _MempoolTx;

  factory MempoolTx.fromJson(Map<String, dynamic> json) =>
      _$MempoolTxFromJson(json);
}

@freezed
abstract class MempoolTxStatus with _$MempoolTxStatus {
  const factory MempoolTxStatus({
    @Default(false) bool confirmed,
    @JsonKey(name: 'block_time', fromJson: _asNullableInt) int? blockTime,
  }) = _MempoolTxStatus;

  factory MempoolTxStatus.fromJson(Map<String, dynamic> json) =>
      _$MempoolTxStatusFromJson(json);
}

@freezed
abstract class MempoolVout with _$MempoolVout {
  const factory MempoolVout({
    @JsonKey(name: 'scriptpubkey_address') String? scriptpubkeyAddress,
    @JsonKey(fromJson: _asInt) @Default(0) int value,
  }) = _MempoolVout;

  factory MempoolVout.fromJson(Map<String, dynamic> json) =>
      _$MempoolVoutFromJson(json);
}

@freezed
abstract class MempoolVin with _$MempoolVin {
  const factory MempoolVin({MempoolPrevout? prevout}) = _MempoolVin;

  factory MempoolVin.fromJson(Map<String, dynamic> json) =>
      _$MempoolVinFromJson(json);
}

@freezed
abstract class MempoolPrevout with _$MempoolPrevout {
  const factory MempoolPrevout({
    @JsonKey(name: 'scriptpubkey_address') String? scriptpubkeyAddress,
    @JsonKey(fromJson: _asInt) @Default(0) int value,
  }) = _MempoolPrevout;

  factory MempoolPrevout.fromJson(Map<String, dynamic> json) =>
      _$MempoolPrevoutFromJson(json);
}
