class Endpoint {
  static String markets({
    required String vsCurrency,
    int page = 1,
    int perPage = 20,
  }) {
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

  static String rwaList() {
    return '/rwas/list';
  }

  static String rwaMarkets() {
    return '/rwas/markets';
  }

  static String rwaDetails(String id) {
    return '/rwas/$id';
  }

  static String rwaIssuers() {
    return '/rwas/issuers/list';
  }

  static String rwaIssuerDetails(String id) {
    return '/rwas/issuers/$id';
  }
}
