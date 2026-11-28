import 'package:freezed_annotation/freezed_annotation.dart';

part 'rwa_models.freezed.dart';
part 'rwa_models.g.dart';

@freezed
abstract class RwaSummary with _$RwaSummary {
  const factory RwaSummary({
    required String id,
    required String symbol,
    required String name,
    @JsonKey(name: 'asset_type') required String assetType,
  }) = _RwaSummary;

  factory RwaSummary.fromJson(Map<String, dynamic> json) =>
      _$RwaSummaryFromJson(json);
}

@freezed
abstract class RwaMarket with _$RwaMarket {
  const factory RwaMarket({
    required String id,
    required String symbol,
    required String name,
    @JsonKey(name: 'asset_type') required String assetType,
    required String image,
    @JsonKey(name: 'tokenized_market_data')
    required RwaTokenizedMarketData tokenizedMarketData,
  }) = _RwaMarket;

  factory RwaMarket.fromJson(Map<String, dynamic> json) =>
      _$RwaMarketFromJson(json);
}

@freezed
abstract class RwaDetail with _$RwaDetail {
  const factory RwaDetail({
    required String id,
    required String symbol,
    required String name,
    @JsonKey(name: 'asset_type') required String assetType,
    required RwaImage image,
    @JsonKey(name: 'web_slug') required String webSlug,
    List<RwaToken>? tokens,
    @JsonKey(name: 'tokenized_market_data')
    RwaTokenizedMarketData? tokenizedMarketData,
    @JsonKey(name: 'perps_market_data') RwaPerpsMarketData? perpsMarketData,
    @JsonKey(name: 'last_updated') required DateTime lastUpdated,
  }) = _RwaDetail;

  factory RwaDetail.fromJson(Map<String, dynamic> json) =>
      _$RwaDetailFromJson(json);
}

@freezed
abstract class RwaIssuerSummary with _$RwaIssuerSummary {
  const factory RwaIssuerSummary({required String id, required String name}) =
      _RwaIssuerSummary;

  factory RwaIssuerSummary.fromJson(Map<String, dynamic> json) =>
      _$RwaIssuerSummaryFromJson(json);
}

@freezed
abstract class RwaIssuerDetail with _$RwaIssuerDetail {
  const factory RwaIssuerDetail({
    required String id,
    required String name,
    @JsonKey(name: 'market_cap') double? marketCap,
    @JsonKey(name: 'market_cap_change_24h') double? marketCapChange24h,
    @JsonKey(name: 'volume_24h') double? volume24h,
    RwaImage? image,
    List<RwaToken>? tokens,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _RwaIssuerDetail;

  factory RwaIssuerDetail.fromJson(Map<String, dynamic> json) =>
      _$RwaIssuerDetailFromJson(json);
}

@freezed
abstract class RwaImage with _$RwaImage {
  const factory RwaImage({
    required String thumb,
    required String small,
    required String large,
  }) = _RwaImage;

  factory RwaImage.fromJson(Map<String, dynamic> json) =>
      _$RwaImageFromJson(json);
}

@freezed
abstract class RwaToken with _$RwaToken {
  const factory RwaToken({
    required String id,
    required String symbol,
    required String name,
    Map<String, String>? platforms,
    @JsonKey(name: 'issuer_details') RwaTokenIssuer? issuerDetails,
    @JsonKey(name: 'perps_market_data') RwaPerpsMarketData? perpsMarketData,
  }) = _RwaToken;

  factory RwaToken.fromJson(Map<String, dynamic> json) =>
      _$RwaTokenFromJson(json);
}

@freezed
abstract class RwaTokenIssuer with _$RwaTokenIssuer {
  const factory RwaTokenIssuer({required String id, required String name}) =
      _RwaTokenIssuer;

  factory RwaTokenIssuer.fromJson(Map<String, dynamic> json) =>
      _$RwaTokenIssuerFromJson(json);
}

@freezed
abstract class RwaPerpsMarketData with _$RwaPerpsMarketData {
  const factory RwaPerpsMarketData({
    @JsonKey(name: 'volume_24h') double? volume24h,
    @JsonKey(name: 'open_interest_24h') double? openInterest24h,
  }) = _RwaPerpsMarketData;

  factory RwaPerpsMarketData.fromJson(Map<String, dynamic> json) =>
      _$RwaPerpsMarketDataFromJson(json);
}

@freezed
abstract class RwaTokenizedMarketData with _$RwaTokenizedMarketData {
  const factory RwaTokenizedMarketData({
    @JsonKey(name: 'current_price') double? currentPrice,
    @JsonKey(name: 'market_cap') double? marketCap,
    @JsonKey(name: 'total_volume') double? totalVolume,
    @JsonKey(name: 'high_24h') double? high24h,
    @JsonKey(name: 'low_24h') double? low24h,
    @JsonKey(name: 'price_change_24h') double? priceChange24h,
    @JsonKey(name: 'price_change_percentage_24h')
    double? priceChangePercentage24h,
    @JsonKey(name: 'market_cap_change_24h') double? marketCapChange24h,
    @JsonKey(name: 'market_cap_change_percentage_24h')
    double? marketCapChangePercentage24h,
    @JsonKey(name: 'last_updated') DateTime? lastUpdated,
    @JsonKey(name: 'sparkline_in_7d') RwaSparklineIn7d? sparklineIn7d,
    @JsonKey(name: 'price_change_percentage_1h_in_currency')
    double? priceChangePercentage1hInCurrency,
    @JsonKey(name: 'price_change_percentage_24h_in_currency')
    double? priceChangePercentage24hInCurrency,
    @JsonKey(name: 'price_change_percentage_7d_in_currency')
    double? priceChangePercentage7dInCurrency,
    @JsonKey(name: 'price_change_percentage_14d_in_currency')
    double? priceChangePercentage14dInCurrency,
    @JsonKey(name: 'price_change_percentage_30d_in_currency')
    double? priceChangePercentage30dInCurrency,
    @JsonKey(name: 'price_change_percentage_200d_in_currency')
    double? priceChangePercentage200dInCurrency,
    @JsonKey(name: 'price_change_percentage_1y_in_currency')
    double? priceChangePercentage1yInCurrency,
  }) = _RwaTokenizedMarketData;

  factory RwaTokenizedMarketData.fromJson(Map<String, dynamic> json) =>
      _$RwaTokenizedMarketDataFromJson(json);
}

@freezed
abstract class RwaSparklineIn7d with _$RwaSparklineIn7d {
  const factory RwaSparklineIn7d({@Default(<double>[]) List<double> price}) =
      _RwaSparklineIn7d;

  factory RwaSparklineIn7d.fromJson(Map<String, dynamic> json) =>
      _$RwaSparklineIn7dFromJson(json);
}
