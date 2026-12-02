import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/features/portofolio/application/portofolio_controller.dart';
import 'package:foxbit/features/portofolio/presentation/portofolio_page.dart';
import 'package:foxbit/shared/models/market_model.dart';
import 'package:foxbit/shared/models/portofolio_model.dart';

PortofolioModel _coin(String id, String symbol, String name, int rank) {
  return PortofolioModel(
    id: id,
    symbol: symbol,
    name: name,
    image: 'https://example.com/$id.png',
    marketCapRank: rank,
  );
}

void main() {
  testWidgets('market cap column sorts descending then ascending', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final originalOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exception is NetworkImageLoadException) return;
      originalOnError?.call(details);
    };
    addTearDown(() => FlutterError.onError = originalOnError);

    final items = [
      _coin('ethereum', 'eth', 'Ethereum', 2),
      _coin('bitcoin', 'btc', 'Bitcoin', 1),
      _coin('solana', 'sol', 'Solana', 3),
    ];
    final markets = {
      'bitcoin': const MarketModel(
        id: 'bitcoin',
        currentPrice: 100,
        marketCap: 100,
      ),
      'ethereum': const MarketModel(
        id: 'ethereum',
        currentPrice: 50,
        marketCap: 50,
      ),
      'solana': const MarketModel(
        id: 'solana',
        currentPrice: 10,
        marketCap: 10,
      ),
    };

    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          portofolioControllerProvider.overrideWithBuild(
            (ref, notifier) => items,
          ),
          portofolioMarketsProvider(DisplayCurrency.usd)
              .overrideWith((ref) async => markets),
        ],
        child: MaterialApp.router(
          routerConfig: GoRouter(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const PortofolioPage(),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Kapitalisasi Pasar'), findsOneWidget);

    double topOf(String name) => tester.getTopLeft(find.text(name)).dy;

    expect(topOf('Ethereum'), lessThan(topOf('Bitcoin')));
    expect(topOf('Bitcoin'), lessThan(topOf('Solana')));

    await tester.tap(find.text('Kapitalisasi Pasar'));
    await tester.pumpAndSettle();
    expect(topOf('Bitcoin'), lessThan(topOf('Ethereum')));
    expect(topOf('Ethereum'), lessThan(topOf('Solana')));

    await tester.tap(find.text('Kapitalisasi Pasar'));
    await tester.pumpAndSettle();
    expect(topOf('Solana'), lessThan(topOf('Ethereum')));
    expect(topOf('Ethereum'), lessThan(topOf('Bitcoin')));
  });

  testWidgets('tapping a row opens the coin detail route', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final originalOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exception is NetworkImageLoadException) return;
      originalOnError?.call(details);
    };
    addTearDown(() => FlutterError.onError = originalOnError);

    final items = [_coin('bitcoin', 'btc', 'Bitcoin', 1)];
    final markets = {
      'bitcoin': const MarketModel(
        id: 'bitcoin',
        currentPrice: 100,
        marketCap: 100,
      ),
    };

    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          portofolioControllerProvider.overrideWithBuild(
            (ref, notifier) => items,
          ),
          portofolioMarketsProvider(DisplayCurrency.usd)
              .overrideWith((ref) async => markets),
        ],
        child: MaterialApp.router(
          routerConfig: GoRouter(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const PortofolioPage(),
              ),
              GoRoute(
                path: '/coin/:id',
                builder: (context, state) => Scaffold(
                  body: Text('detail-${state.pathParameters['id']}'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Bitcoin'));
    await tester.pumpAndSettle();

    expect(find.text('detail-bitcoin'), findsOneWidget);
  });
}
