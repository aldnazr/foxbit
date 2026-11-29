<img src="preview/banner.webp" alt="Foxbit Banner" />

# Foxbit

Foxbit is a Flutter app for tracking cryptocurrency markets, following market news, and watching Bitcoin and Ethereum addresses. It reads data from CoinGecko, Alternative.me, Mempool.space, Etherscan, and the Cointelegraph, CoinDesk, and Decrypt RSS feeds.

## Features

- Market: a paginated coin list with sparklines and 24h change, a trending tab, a portfolio summary card, and prices in IDR or USD.
- Real-world assets: tokenized stocks, commodities, and ETFs from CoinGecko, with filters, search, asset details, and issuer profiles.
- Coin detail: line and candlestick charts over 1D, 7D, 14D, 1M, 1Y, and All ranges, live price polling, market statistics, a crypto to fiat converter, favorites, and a button to add the coin to the portfolio.
- Portfolio: a watchlist of saved coins stored on the device with Hive CE, plus a summary that includes monitored wallet balances.
- Insight: Fear & Greed index from Alternative.me, a global market summary, and crypto news from Cointelegraph, CoinDesk, and Decrypt.
- Wallet monitoring: watch BTC and ETH addresses without signing transactions. Shows balance, transaction history, fiat value, and links to Mempool.space or Etherscan. The address check rejects private keys and seed phrases.
- Search: coin search by name or symbol with debounced queries and navigation into coin detail.
- Settings: local login and registration, theme (system, light, dark), display currency, balance visibility, and logout.

## Tech stack

- Framework: Flutter with Dart SDK `^3.13.0`
- State management: Riverpod 3 (`flutter_riverpod`, `riverpod_annotation`, `riverpod_generator`)
- Navigation: `go_router` with `StatefulShellRoute` and custom fade and slide transitions
- Networking: `dio` and `http` for API calls, `xml` for RSS parsing
- Storage: Hive CE for portfolio and wallets, SharedPreferences for session, theme, currency, and balance visibility
- UI: `material_ui`, `fl_chart`, `skeletonizer`, `flutter_svg`, `url_launcher`, `flutter_native_splash`, and SF Pro Display fonts
- Code generation: Freezed, `json_serializable`, and `riverpod_generator`
- CI: GitHub Actions builds a release APK on pushes to `main`, version tags, and pull requests

## Data sources

| Data | Source |
| --- | --- |
| Coin markets, charts, search, trending, global metrics, and RWA | CoinGecko API |
| Fear & Greed index | Alternative.me |
| Crypto news | Cointelegraph, CoinDesk, and Decrypt RSS feeds |
| Bitcoin balance and transactions | Mempool.space |
| Ethereum balance and transactions | Etherscan |

## Configuration

Copy `env.example.json` to `env.json`, then fill in the required API keys:

```json
{
  "COINGECKO_DEMO_KEY": "your_coingecko_demo_api_key",
  "ETHERSCAN_API_KEY": "your_etherscan_api_key"
}
```

`env.json` is listed in `.gitignore`, so keys stay out of version control.

The remaining values in `env.example.json` have defaults. Change them only when you use a different API host or news feed.

| Variable | Required | Default | Purpose |
| --- | --- | --- | --- |
| `COINGECKO_DEMO_KEY` | Yes | none | Market, chart, search, global, and RWA requests, sent as `x-cg-demo-api-key` |
| `ETHERSCAN_API_KEY` | For ETH wallets | none | Ethereum balance and transaction history. BTC wallets use Mempool.space and need no key |
| `COINGECKO_BASE_URL` | No | `https://api.coingecko.com/api/v3` | CoinGecko API base URL |
| `ALTERNATIVE_BASE_URL` | No | `https://api.alternative.me` | Fear & Greed API base URL |
| `MEMPOOL_BASE_URL` | No | `https://mempool.space/api` | Bitcoin wallet API base URL |
| `ETHERSCAN_BASE_URL` | No | `https://api.etherscan.io/v2/api` | Etherscan API base URL |
| `RSS_COINTELEGRAPH_URL` | No | `https://cointelegraph.com/rss` | News feed |
| `RSS_COINDESK_URL` | No | `https://www.coindesk.com/arc/outboundfeeds/rss/?outputType=xml` | News feed |
| `RSS_DECRYPT_URL` | No | `https://decrypt.co/feed` | News feed |

## Setup and running

### Prerequisites

- Flutter with Dart SDK 3.13 or newer
- Android SDK for APK builds

### Steps

1. Clone the repository:

   ```bash
   git clone https://github.com/aldnazr/foxbit.git
   cd foxbit
   ```

2. Create the local environment file:

   ```bash
   cp env.example.json env.json
   ```

   PowerShell:

   ```powershell
   Copy-Item env.example.json env.json
   ```

   Fill in `COINGECKO_DEMO_KEY` and, for Ethereum wallets, `ETHERSCAN_API_KEY`.

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Generate code:

   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

   Run this after changing Freezed models, JSON models, or Riverpod providers. Generated `.g.dart` and `.freezed.dart` files are committed.

5. Run the app:

   ```bash
   flutter run --dart-define-from-file=env.json
   ```

## Building for production

Build a release APK:

```bash
flutter build apk --release --dart-define-from-file=env.json
```

The APK is written to `build/app/outputs/flutter-apk/app-release.apk`.

The workflow in `.github/workflows/build-apk.yml` builds the APK on pushes to `main`, on `v*` tags, and on pull requests. On `main` and version tags it publishes a GitHub release with the APK attached. Add `COINGECKO_DEMO_KEY` and `ETHERSCAN_API_KEY` as repository secrets. Optional base URL and RSS variables fall back to the defaults in `lib/core/config/env.dart`.

## Project structure

```text
lib/
  app/        App shell, router, theme, and design tokens
  core/       Config, networking, storage, formatting, and shared utilities
  data/       CoinGecko client and endpoint builders
  features/   Feature modules: auth, coin_detail, home, insight, market, portofolio, rwa, search, settings, wallet
  shared/     Models and reusable widgets
```

## Notes

- Wallet monitoring is watch-only. Foxbit accepts public addresses only, and the validator rejects values that look like a 64-character private key or a 12-word seed phrase.
- Login and registration stay on the device. Credentials are stored in SharedPreferences and are not sent to a server, so this is not a replacement for server-side authentication.
