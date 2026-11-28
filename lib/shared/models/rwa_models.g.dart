// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rwa_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RwaSummary _$RwaSummaryFromJson(Map<String, dynamic> json) => _RwaSummary(
  id: json['id'] as String,
  symbol: json['symbol'] as String,
  name: json['name'] as String,
  assetType: json['asset_type'] as String,
);

Map<String, dynamic> _$RwaSummaryToJson(_RwaSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'symbol': instance.symbol,
      'name': instance.name,
      'asset_type': instance.assetType,
    };

_RwaMarket _$RwaMarketFromJson(Map<String, dynamic> json) => _RwaMarket(
  id: json['id'] as String,
  symbol: json['symbol'] as String,
  name: json['name'] as String,
  assetType: json['asset_type'] as String,
  image: json['image'] as String,
  tokenizedMarketData: RwaTokenizedMarketData.fromJson(
    json['tokenized_market_data'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$RwaMarketToJson(_RwaMarket instance) =>
    <String, dynamic>{
      'id': instance.id,
      'symbol': instance.symbol,
      'name': instance.name,
      'asset_type': instance.assetType,
      'image': instance.image,
      'tokenized_market_data': instance.tokenizedMarketData,
    };

_RwaDetail _$RwaDetailFromJson(Map<String, dynamic> json) => _RwaDetail(
  id: json['id'] as String,
  symbol: json['symbol'] as String,
  name: json['name'] as String,
  assetType: json['asset_type'] as String,
  image: RwaImage.fromJson(json['image'] as Map<String, dynamic>),
  webSlug: json['web_slug'] as String,
  tokens: (json['tokens'] as List<dynamic>?)
      ?.map((e) => RwaToken.fromJson(e as Map<String, dynamic>))
      .toList(),
  tokenizedMarketData: json['tokenized_market_data'] == null
      ? null
      : RwaTokenizedMarketData.fromJson(
          json['tokenized_market_data'] as Map<String, dynamic>,
        ),
  perpsMarketData: json['perps_market_data'] == null
      ? null
      : RwaPerpsMarketData.fromJson(
          json['perps_market_data'] as Map<String, dynamic>,
        ),
  lastUpdated: DateTime.parse(json['last_updated'] as String),
);

Map<String, dynamic> _$RwaDetailToJson(_RwaDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'symbol': instance.symbol,
      'name': instance.name,
      'asset_type': instance.assetType,
      'image': instance.image,
      'web_slug': instance.webSlug,
      'tokens': instance.tokens,
      'tokenized_market_data': instance.tokenizedMarketData,
      'perps_market_data': instance.perpsMarketData,
      'last_updated': instance.lastUpdated.toIso8601String(),
    };

_RwaIssuerSummary _$RwaIssuerSummaryFromJson(Map<String, dynamic> json) =>
    _RwaIssuerSummary(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$RwaIssuerSummaryToJson(_RwaIssuerSummary instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_RwaIssuerDetail _$RwaIssuerDetailFromJson(Map<String, dynamic> json) =>
    _RwaIssuerDetail(
      id: json['id'] as String,
      name: json['name'] as String,
      marketCap: (json['market_cap'] as num?)?.toDouble(),
      marketCapChange24h: (json['market_cap_change_24h'] as num?)?.toDouble(),
      volume24h: (json['volume_24h'] as num?)?.toDouble(),
      image: json['image'] == null
          ? null
          : RwaImage.fromJson(json['image'] as Map<String, dynamic>),
      tokens: (json['tokens'] as List<dynamic>?)
          ?.map((e) => RwaToken.fromJson(e as Map<String, dynamic>))
          .toList(),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$RwaIssuerDetailToJson(_RwaIssuerDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'market_cap': instance.marketCap,
      'market_cap_change_24h': instance.marketCapChange24h,
      'volume_24h': instance.volume24h,
      'image': instance.image,
      'tokens': instance.tokens,
      'updated_at': instance.updatedAt.toIso8601String(),
    };

_RwaImage _$RwaImageFromJson(Map<String, dynamic> json) => _RwaImage(
  thumb: json['thumb'] as String,
  small: json['small'] as String,
  large: json['large'] as String,
);

Map<String, dynamic> _$RwaImageToJson(_RwaImage instance) => <String, dynamic>{
  'thumb': instance.thumb,
  'small': instance.small,
  'large': instance.large,
};

_RwaToken _$RwaTokenFromJson(Map<String, dynamic> json) => _RwaToken(
  id: json['id'] as String,
  symbol: json['symbol'] as String,
  name: json['name'] as String,
  platforms: (json['platforms'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  issuerDetails: json['issuer_details'] == null
      ? null
      : RwaTokenIssuer.fromJson(json['issuer_details'] as Map<String, dynamic>),
  perpsMarketData: json['perps_market_data'] == null
      ? null
      : RwaPerpsMarketData.fromJson(
          json['perps_market_data'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$RwaTokenToJson(_RwaToken instance) => <String, dynamic>{
  'id': instance.id,
  'symbol': instance.symbol,
  'name': instance.name,
  'platforms': instance.platforms,
  'issuer_details': instance.issuerDetails,
  'perps_market_data': instance.perpsMarketData,
};

_RwaTokenIssuer _$RwaTokenIssuerFromJson(Map<String, dynamic> json) =>
    _RwaTokenIssuer(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$RwaTokenIssuerToJson(_RwaTokenIssuer instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_RwaPerpsMarketData _$RwaPerpsMarketDataFromJson(Map<String, dynamic> json) =>
    _RwaPerpsMarketData(
      volume24h: (json['volume_24h'] as num?)?.toDouble(),
      openInterest24h: (json['open_interest_24h'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$RwaPerpsMarketDataToJson(_RwaPerpsMarketData instance) =>
    <String, dynamic>{
      'volume_24h': instance.volume24h,
      'open_interest_24h': instance.openInterest24h,
    };

_RwaTokenizedMarketData _$RwaTokenizedMarketDataFromJson(
  Map<String, dynamic> json,
) => _RwaTokenizedMarketData(
  currentPrice: (json['current_price'] as num?)?.toDouble(),
  marketCap: (json['market_cap'] as num?)?.toDouble(),
  totalVolume: (json['total_volume'] as num?)?.toDouble(),
  high24h: (json['high_24h'] as num?)?.toDouble(),
  low24h: (json['low_24h'] as num?)?.toDouble(),
  priceChange24h: (json['price_change_24h'] as num?)?.toDouble(),
  priceChangePercentage24h: (json['price_change_percentage_24h'] as num?)
      ?.toDouble(),
  marketCapChange24h: (json['market_cap_change_24h'] as num?)?.toDouble(),
  marketCapChangePercentage24h:
      (json['market_cap_change_percentage_24h'] as num?)?.toDouble(),
  lastUpdated: json['last_updated'] == null
      ? null
      : DateTime.parse(json['last_updated'] as String),
  sparklineIn7d: json['sparkline_in_7d'] == null
      ? null
      : RwaSparklineIn7d.fromJson(
          json['sparkline_in_7d'] as Map<String, dynamic>,
        ),
  priceChangePercentage1hInCurrency:
      (json['price_change_percentage_1h_in_currency'] as num?)?.toDouble(),
  priceChangePercentage24hInCurrency:
      (json['price_change_percentage_24h_in_currency'] as num?)?.toDouble(),
  priceChangePercentage7dInCurrency:
      (json['price_change_percentage_7d_in_currency'] as num?)?.toDouble(),
  priceChangePercentage14dInCurrency:
      (json['price_change_percentage_14d_in_currency'] as num?)?.toDouble(),
  priceChangePercentage30dInCurrency:
      (json['price_change_percentage_30d_in_currency'] as num?)?.toDouble(),
  priceChangePercentage200dInCurrency:
      (json['price_change_percentage_200d_in_currency'] as num?)?.toDouble(),
  priceChangePercentage1yInCurrency:
      (json['price_change_percentage_1y_in_currency'] as num?)?.toDouble(),
);

Map<String, dynamic> _$RwaTokenizedMarketDataToJson(
  _RwaTokenizedMarketData instance,
) => <String, dynamic>{
  'current_price': instance.currentPrice,
  'market_cap': instance.marketCap,
  'total_volume': instance.totalVolume,
  'high_24h': instance.high24h,
  'low_24h': instance.low24h,
  'price_change_24h': instance.priceChange24h,
  'price_change_percentage_24h': instance.priceChangePercentage24h,
  'market_cap_change_24h': instance.marketCapChange24h,
  'market_cap_change_percentage_24h': instance.marketCapChangePercentage24h,
  'last_updated': instance.lastUpdated?.toIso8601String(),
  'sparkline_in_7d': instance.sparklineIn7d,
  'price_change_percentage_1h_in_currency':
      instance.priceChangePercentage1hInCurrency,
  'price_change_percentage_24h_in_currency':
      instance.priceChangePercentage24hInCurrency,
  'price_change_percentage_7d_in_currency':
      instance.priceChangePercentage7dInCurrency,
  'price_change_percentage_14d_in_currency':
      instance.priceChangePercentage14dInCurrency,
  'price_change_percentage_30d_in_currency':
      instance.priceChangePercentage30dInCurrency,
  'price_change_percentage_200d_in_currency':
      instance.priceChangePercentage200dInCurrency,
  'price_change_percentage_1y_in_currency':
      instance.priceChangePercentage1yInCurrency,
};

_RwaSparklineIn7d _$RwaSparklineIn7dFromJson(Map<String, dynamic> json) =>
    _RwaSparklineIn7d(
      price:
          (json['price'] as List<dynamic>?)
              ?.map((e) => (e as num).toDouble())
              .toList() ??
          const <double>[],
    );

Map<String, dynamic> _$RwaSparklineIn7dToJson(_RwaSparklineIn7d instance) =>
    <String, dynamic>{'price': instance.price};
