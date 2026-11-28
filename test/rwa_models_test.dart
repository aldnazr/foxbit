import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxbit/shared/models/rwa_models.dart';

List<Map<String, dynamic>> jsonDecodeList(String source) =>
    (jsonDecode(source) as List<dynamic>).cast<Map<String, dynamic>>();

Map<String, dynamic> jsonDecodeMap(String source) =>
    jsonDecode(source) as Map<String, dynamic>;

const _rwaListJson = '''
[
  {
    "id": "gold",
    "symbol": "gold",
    "name": "Gold",
    "asset_type": "commodity"
  },
  {
    "id": "tesla-xstock",
    "symbol": "tsla",
    "name": "Tesla",
    "asset_type": "stock"
  }
]
''';

const _rwaMarketsJson = '''
[
  {
    "id": "gold",
    "symbol": "gold",
    "name": "Gold",
    "asset_type": "commodity",
    "image": "https://assets.coingecko.com/rwa/gold/large.png",
    "tokenized_market_data": {
      "current_price": 2650.42,
      "market_cap": 18200000000.0,
      "total_volume": 254000000.0,
      "high_24h": 2671.13,
      "low_24h": 2634.57,
      "price_change_24h": 12.35,
      "price_change_percentage_24h": 0.47,
      "market_cap_change_24h": 84000000.0,
      "market_cap_change_percentage_24h": 0.46,
      "last_updated": "2026-09-16T06:49:00Z",
      "sparkline_in_7d": {
        "price": [2610.1, 2622.35, 2634.8, 2650.42]
      },
      "price_change_percentage_1h_in_currency": 0.03,
      "price_change_percentage_24h_in_currency": 0.47,
      "price_change_percentage_7d_in_currency": 1.82
    }
  }
]
''';

const _rwaDetailJson = '''
{
  "id": "gold",
  "symbol": "gold",
  "name": "Gold",
  "asset_type": "commodity",
  "image": {
    "thumb": "https://assets.coingecko.com/rwa/gold/thumb.png",
    "small": "https://assets.coingecko.com/rwa/gold/small.png",
    "large": "https://assets.coingecko.com/rwa/gold/large.png"
  },
  "web_slug": "gold",
  "tokens": [
    {
      "id": "tether-gold",
      "symbol": "xaut",
      "name": "Tether Gold",
      "platforms": {
        "ethereum": "0x68749665ff8d2d112fa859aa293f07a622782f38"
      },
      "issuer_details": {
        "id": "tether",
        "name": "Tether"
      },
      "perps_market_data": {
        "volume_24h": 15200000.0,
        "open_interest_24h": 4800000.0
      }
    }
  ],
  "tokenized_market_data": {
    "current_price": 2650.42,
    "market_cap": 18200000000.0,
    "total_volume": 254000000.0
  },
  "perps_market_data": {
    "volume_24h": 15200000.0,
    "open_interest_24h": 4800000.0
  },
  "last_updated": "2026-09-16T06:49:00Z"
}
''';

const _rwaDetailMinimalJson = '''
{
  "id": "gold",
  "symbol": "gold",
  "name": "Gold",
  "asset_type": "commodity",
  "image": {
    "thumb": "https://assets.coingecko.com/rwa/gold/thumb.png",
    "small": "https://assets.coingecko.com/rwa/gold/small.png",
    "large": "https://assets.coingecko.com/rwa/gold/large.png"
  },
  "web_slug": "gold",
  "last_updated": "2026-09-16T06:49:00Z"
}
''';

const _rwaIssuersListJson = '''
[
  {
    "id": "xstocks-ecosystem",
    "name": "xStocks Ecosystem"
  },
  {
    "id": "tether",
    "name": "Tether"
  }
]
''';

const _rwaIssuerDetailJson = '''
{
  "id": "xstocks-ecosystem",
  "name": "xStocks Ecosystem",
  "market_cap": 342000000.0,
  "market_cap_change_24h": 1.24,
  "volume_24h": 18700000.0,
  "image": {
    "thumb": "https://assets.coingecko.com/rwa/issuers/xstocks/thumb.png",
    "small": "https://assets.coingecko.com/rwa/issuers/xstocks/small.png",
    "large": "https://assets.coingecko.com/rwa/issuers/xstocks/large.png"
  },
  "tokens": [
    {
      "id": "tesla-xstock",
      "symbol": "tsla",
      "name": "Tesla",
      "platforms": {
        "ethereum": "0x1234567890abcdef1234567890abcdef12345678",
        "solana": "7abcdefghijklmnopqrstuvwxyz1234567890abcd"
      }
    }
  ],
  "updated_at": "2026-09-16T06:49:00Z"
}
''';

void main() {
  test('parses RWA list', () {
    final list = (jsonDecodeList(_rwaListJson))
        .map(RwaSummary.fromJson)
        .toList();

    expect(list, hasLength(2));
    expect(list.first.id, 'gold');
    expect(list.first.assetType, 'commodity');
  });

  test('parses RWA markets', () {
    final list = (jsonDecodeList(_rwaMarketsJson))
        .map(RwaMarket.fromJson)
        .toList();

    final market = list.single;
    expect(market.assetType, 'commodity');
    expect(market.tokenizedMarketData.currentPrice, 2650.42);
    expect(market.tokenizedMarketData.sparklineIn7d?.price, [
      2610.1,
      2622.35,
      2634.8,
      2650.42,
    ]);
  });

  test('parses RWA detail', () {
    final detail = RwaDetail.fromJson(jsonDecodeMap(_rwaDetailJson));

    expect(detail.image.large, contains('gold/large.png'));
    expect(detail.tokens, hasLength(1));
    expect(
      detail.tokens?.first.platforms?['ethereum'],
      '0x68749665ff8d2d112fa859aa293f07a622782f38',
    );
    expect(detail.webSlug, 'gold');
    expect(detail.lastUpdated, DateTime.parse('2026-09-16T06:49:00Z'));
  });

  test('parses RWA detail without optional sections', () {
    final detail = RwaDetail.fromJson(jsonDecodeMap(_rwaDetailMinimalJson));

    expect(detail.tokens, isNull);
    expect(detail.tokenizedMarketData, isNull);
    expect(detail.perpsMarketData, isNull);
  });

  test('parses RWA issuers list', () {
    final list = (jsonDecodeList(_rwaIssuersListJson))
        .map(RwaIssuerSummary.fromJson)
        .toList();

    expect(list, hasLength(2));
    expect(list.first.id, 'xstocks-ecosystem');
    expect(list.first.name, 'xStocks Ecosystem');
  });

  test('parses RWA issuer detail', () {
    final issuer = RwaIssuerDetail.fromJson(
      jsonDecodeMap(_rwaIssuerDetailJson),
    );

    expect(issuer.marketCap, 342000000.0);
    expect(issuer.tokens?.first.platforms, hasLength(2));
    expect(issuer.updatedAt, DateTime.parse('2026-09-16T06:49:00Z'));
  });
}
