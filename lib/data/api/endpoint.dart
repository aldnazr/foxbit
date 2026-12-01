import 'package:foxbit/core/config/env.dart';

class Endpoint {
  static String _etherscan(Map<String, String> params) {
    final query = <String, String>{
      'chainid': '1',
      'apikey': Env.etherscanApiKey,
      ...params,
    };
    return '?${query.entries.map((e) => '${e.key}=${Uri.encodeQueryComponent(e.value)}').join('&')}';
  }

  static String mempoolAddress(String address) => '/address/$address';

  static String mempoolTxs(String address) => '/address/$address/txs';

  static String etherscanBalance(String address) => _etherscan({
    'module': 'account',
    'action': 'balance',
    'address': address,
    'tag': 'latest',
  });

  static String etherscanTxs(String address, {int page = 1, int offset = 20}) =>
      _etherscan({
        'module': 'account',
        'action': 'txlist',
        'address': address,
        'startblock': '0',
        'endblock': '99999999',
        'page': '$page',
        'offset': '$offset',
        'sort': 'desc',
      });

  static String markets({
    required String vsCurrency,
    int page = 1,
    int perPage = 20,
    String? ids,
  }) {
    if (ids != null && ids.isNotEmpty) {
      return '/coins/markets?vs_currency=$vsCurrency'
          '&ids=${Uri.encodeQueryComponent(ids)}'
          '&sparkline=true&price_change_percentage=24h';
    }
    return '/coins/markets?vs_currency=$vsCurrency'
        '&page=$page&per_page=$perPage'
        '&sparkline=true&price_change_percentage=24h';
  }

  static String details(String id) {
    return '/coins/$id?localization=false&tickers=false'
        '&community_data=false&developer_data=false';
  }

  static String marketChart({
    required String coinId,
    required Object days,
    required String vsCurrency,
  }) {
    return '/coins/$coinId/market_chart?vs_currency=$vsCurrency&days=$days';
  }

  static String ohlc({
    required String coinId,
    required Object days,
    required String vsCurrency,
  }) {
    return '/coins/$coinId/ohlc?vs_currency=$vsCurrency&days=$days';
  }

  static String trending() {
    return "/search/trending";
  }

  static String search(String query) =>
      '/search?query=${Uri.encodeQueryComponent(query)}';

  static String rwaList({String? assetType}) {
    final suffix = assetType == null ? '' : '?asset_type=$assetType';
    return '/rwas/list$suffix';
  }

  static String rwaMarkets({
    String? assetType,
    int page = 1,
    int perPage = 50,
  }) {
    final params = <String>['page=$page', 'per_page=$perPage'];
    if (assetType != null) params.add('asset_type=$assetType');
    params.add('sparkline=true');
    params.add('price_change_percentage=24h');
    return '/rwas/markets?${params.join('&')}';
  }

  static String rwaDetails(String id) {
    return '/rwas/$id?sparkline=true&tokens=true'
        '&tokenized_market_data=true&perps_market_data=true';
  }

  static String rwaIssuers() {
    return '/rwas/issuers/list';
  }

  static String rwaIssuerDetails(String id) {
    return '/rwas/issuers/$id';
  }
}
