// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'etherscan_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EtherscanBalanceResponse _$EtherscanBalanceResponseFromJson(
  Map<String, dynamic> json,
) => _EtherscanBalanceResponse(
  status: json['status'] == null ? '0' : _asString(json['status']),
  message: json['message'] == null ? '' : _asString(json['message']),
  result: json['result'] == null ? '0' : _asString(json['result']),
);

Map<String, dynamic> _$EtherscanBalanceResponseToJson(
  _EtherscanBalanceResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'result': instance.result,
};

_EtherscanTxListResponse _$EtherscanTxListResponseFromJson(
  Map<String, dynamic> json,
) => _EtherscanTxListResponse(
  status: json['status'] == null ? '0' : _asString(json['status']),
  message: json['message'] == null ? '' : _asString(json['message']),
  result: json['result'] == null
      ? const EtherscanTxResult()
      : _asTxResult(json['result']),
);

_EtherscanTx _$EtherscanTxFromJson(Map<String, dynamic> json) => _EtherscanTx(
  hash: json['hash'] == null ? '' : _asString(json['hash']),
  to: json['to'] == null ? '' : _asString(json['to']),
  value: json['value'] == null ? '0' : _asString(json['value']),
  timeStamp: json['timeStamp'] == null ? 0 : _asInt(json['timeStamp']),
  isError: json['isError'] == null ? '0' : _asString(json['isError']),
);

Map<String, dynamic> _$EtherscanTxToJson(_EtherscanTx instance) =>
    <String, dynamic>{
      'hash': instance.hash,
      'to': instance.to,
      'value': instance.value,
      'timeStamp': instance.timeStamp,
      'isError': instance.isError,
    };
