import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/features/auth/application/auth_controller.dart';
import 'package:foxbit/features/auth/presentation/change_pin_page.dart';
import 'package:foxbit/features/auth/presentation/login_page.dart';
import 'package:foxbit/features/auth/presentation/splash_page.dart';
import 'package:foxbit/features/coin_detail/presentation/coin_detail_page.dart';
import 'package:foxbit/features/home/presentation/home_shell.dart';
import 'package:foxbit/features/insight/presentation/insight_page.dart';
import 'package:foxbit/features/market/presentation/market_page.dart';
import 'package:foxbit/features/portofolio/presentation/portofolio_page.dart';
import 'package:foxbit/features/rwa/presentation/rwa_detail_page.dart';
import 'package:foxbit/features/rwa/presentation/rwa_issuer_detail_page.dart';
import 'package:foxbit/features/search/presentation/search_page.dart';
import 'package:foxbit/features/settings/presentation/setting_page.dart';
import 'package:foxbit/features/wallet/presentation/wallet_detail_page.dart';
import 'package:foxbit/features/wallet/presentation/wallet_page.dart';
import 'package:foxbit/shared/models/coin_detail_args.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final notifier = RouterNotifier(ref);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: notifier,
    redirect: (context, state) {
      final authAsync = ref.read(authControllerProvider);
      final location = state.matchedLocation;
      final isLoginRoute = location == '/login';
      final isSplashRoute = location == '/splash';

      if (authAsync.isLoading) {
        return isSplashRoute ? null : '/splash';
      }

      final authState = authAsync.value;
      if (authState == null) {
        return isLoginRoute ? null : '/login';
      }

      if (!authState.isAuthenticated && !isLoginRoute) {
        return '/login';
      }
      if (authState.isAuthenticated && (isLoginRoute || isSplashRoute)) {
        return '/market';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/', redirect: (_, _) => '/market'),
      GoRoute(
        path: '/splash',
        pageBuilder: (context, state) =>
            _fadeSlidePage(key: state.pageKey, child: const SplashPage()),
      ),
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) =>
            _fadeSlidePage(key: state.pageKey, child: const LoginPage()),
      ),
      GoRoute(
        path: '/settings',
        pageBuilder: (context, state) =>
            _fadeSlidePage(key: state.pageKey, child: const SettingPage()),
      ),
      GoRoute(
        path: '/settings/change-pin',
        pageBuilder: (context, state) =>
            _fadeSlidePage(key: state.pageKey, child: const ChangePinPage()),
      ),
      GoRoute(
        path: '/coin/:id',
        pageBuilder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          final args = state.extra as CoinDetailArgs?;
          return _fadeSlidePage(
            key: state.pageKey,
            child: CoinDetailPage(id: id, args: args),
          );
        },
      ),
      GoRoute(
        path: '/rwa/issuers/:id',
        pageBuilder: (context, state) => _fadeSlidePage(
          key: state.pageKey,
          child: RwaIssuerDetailPage(id: state.pathParameters['id'] ?? ''),
        ),
      ),
      GoRoute(
        path: '/rwa/:id',
        pageBuilder: (context, state) => _fadeSlidePage(
          key: state.pageKey,
          child: RwaDetailPage(id: state.pathParameters['id'] ?? ''),
        ),
      ),
      GoRoute(
        path: '/wallet/:id',
        name: 'walletDetail',
        builder: (context, state) =>
            WalletDetailPage(walletId: state.pathParameters['id']!),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return HomeShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/market',
                builder: (context, state) => const MarketPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/portofolio',
                builder: (context, state) => const PortofolioPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/search',
                name: 'search',
                builder: (context, state) => const SearchPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/insight',
                name: 'insight',
                builder: (context, state) => const InsightPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/wallet',
                name: 'wallet',
                builder: (context, state) => const WalletPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

CustomTransitionPage<void> _fadeSlidePage({
  required LocalKey key,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: key,
    child: child,
    transitionDuration: AppDesign.base,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(parent: animation, curve: AppDesign.curve);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0, 0.04),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen<AsyncValue<AuthState>>(
      authControllerProvider,
      (_, _) => notifyListeners(),
    );
  }
}
