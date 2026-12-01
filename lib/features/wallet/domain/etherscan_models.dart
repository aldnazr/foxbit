import 'package:freezed_annotation/freezed_annotation.dart';

part 'etherscan_models.freezed.dart';
part 'etherscan_models.g.dart';

String _asString(dynamic value) => value?.toString() ?? '';

int _asInt(dynamic value) {
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

List<EtherscanTx> _asTxList(dynamic value) {
  if (value is! List) return const [];
  return value
      .whereType<Map>()
      .map((entry) => EtherscanTx.fromJson(Map<String, dynamic>.from(entry)))
      .toList();
}

String _asError(dynamic value) => value is String ? value : '';

EtherscanTxResult _asTxResult(dynamic value) {
  return EtherscanTxResult(txs: _asTxList(value), error: _asError(value));
}

@freezed
abstract class EtherscanBalanceResponse with _$EtherscanBalanceResponse {
  const factory EtherscanBalanceResponse({
    @JsonKey(fromJson: _asString) @Default('0') String status,
    @JsonKey(fromJson: _asString) @Default('') String message,
    @JsonKey(fromJson: _asString) @Default('0') String result,
  }) = _EtherscanBalanceResponse;

  factory EtherscanBalanceResponse.fromJson(Map<String, dynamic> json) =>
      _$EtherscanBalanceResponseFromJson(json);
}

@Freezed(toJson: false)
abstract class EtherscanTxListResponse with _$EtherscanTxListResponse {
  const factory EtherscanTxListResponse({
    @JsonKey(fromJson: _asString) @Default('0') String status,
    @JsonKey(fromJson: _asString) @Default('') String message,
    @JsonKey(name: 'result', fromJson: _asTxResult)
    @Default(EtherscanTxResult())
    EtherscanTxResult result,
  }) = _EtherscanTxListResponse;

  factory EtherscanTxListResponse.fromJson(Map<String, dynamic> json) =>
      _$EtherscanTxListResponseFromJson(json);
}

@freezed
abstract class EtherscanTxResult with _$EtherscanTxResult {
  const factory EtherscanTxResult({
    @Default(<EtherscanTx>[]) List<EtherscanTx> txs,
    @Default('') String error,
  }) = _EtherscanTxResult;
}

@freezed
abstract class EtherscanTx with _$EtherscanTx {
  const factory EtherscanTx({
    @JsonKey(fromJson: _asString) @Default('') String hash,
    @JsonKey(fromJson: _asString) @Default('') String to,
    @JsonKey(fromJson: _asString) @Default('0') String value,
    @JsonKey(name: 'timeStamp', fromJson: _asInt) @Default(0) int timeStamp,
    @JsonKey(name: 'isError', fromJson: _asString) @Default('0') String isError,
  }) = _EtherscanTx;

  factory EtherscanTx.fromJson(Map<String, dynamic> json) =>
      _$EtherscanTxFromJson(json);
}
