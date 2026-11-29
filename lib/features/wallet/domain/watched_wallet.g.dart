// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'watched_wallet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WatchedWallet _$WatchedWalletFromJson(Map<String, dynamic> json) =>
    _WatchedWallet(
      id: json['id'] as String,
      label: json['label'] as String,
      chain: $enumDecode(_$ChainEnumMap, json['chain']),
      address: json['address'] as String,
      addedAt: DateTime.parse(json['addedAt'] as String),
    );

Map<String, dynamic> _$WatchedWalletToJson(_WatchedWallet instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'chain': _$ChainEnumMap[instance.chain]!,
      'address': instance.address,
      'addedAt': instance.addedAt.toIso8601String(),
    };

const _$ChainEnumMap = {Chain.btc: 'btc', Chain.eth: 'eth'};
