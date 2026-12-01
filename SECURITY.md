# Security Policy

Foxbit is an open-source Flutter app for tracking crypto markets and monitoring
Bitcoin and Ethereum addresses. It has no backend of its own: all data is fetched
from third-party APIs and app data is stored on the device. This policy covers the
app source code, its local storage, and its build workflow.

## Supported Versions

Security fixes land on the latest release only. Older releases are not patched.

| Version        | Supported          |
| -------------- | ------------------ |
| 1.4.x (latest) | :white_check_mark: |
| < 1.4          | :x:                |

The current version is listed in `pubspec.yaml`. Update to the latest release
before reporting an issue that may already be fixed.

## Reporting a Vulnerability

Do not open a public issue for a security problem. Report it privately through
GitHub Security Advisories:

https://github.com/aldnazr/foxbit/security/advisories/new

Include as much as you can:

- A description of the issue and its impact.
- Steps to reproduce, or a proof of concept.
- The app version (`pubspec.yaml`) and platform (Android version, device).
- Whether the issue also affects the latest release.

What to expect:

- We aim to acknowledge a report within 7 days.
- We aim to give an initial assessment within 14 days.
- If the report is accepted, we will fix it and credit you in the release notes
  unless you ask to stay anonymous.
- If it is declined, we will explain why, for example because it is out of scope
  or depends on a third party.

Please give us time to ship a fix before disclosing the issue publicly.

## Scope

In scope:

- The Flutter source in `lib/`, including auth, storage, networking, and wallet
  address handling.
- How the app stores data on the device (Hive CE, SharedPreferences, and
  `flutter_secure_storage`).
- How API keys are injected at build time and handled by the GitHub Actions
  workflow.
- Anything that could leak a user's PIN, watched wallet addresses, portfolio, or
  API keys.

Out of scope:

- Vulnerabilities in third-party services and APIs: CoinGecko, Alternative.me,
  Mempool.space, Etherscan, Cointelegraph, CoinDesk, and Decrypt. Report those to
  the provider.
- Vulnerabilities in upstream packages. Report those to the package maintainer;
  we will update the dependency.
- A compromised device, rooted device, or malware with access to app storage.
- Public blockchain data. Watched addresses and their balances are public by
  design.
- Social engineering, spam, or denial-of-service against third-party APIs.

## Security Design Notes

- Wallets are watch-only. Foxbit never asks for or stores private keys or seed
  phrases, and the address validator rejects values that look like a 64-character
  private key or a 12-word seed phrase.
- The app PIN is stored with `flutter_secure_storage`, backed by the Android
  keystore. Biometric unlock uses `local_auth`.
- Portfolio and watched wallets are stored locally with Hive CE. They are not
  synced to a server.
- Login and registration are local to the device. They are a convenience lock,
  not server-side authentication.
- API keys are read from `env.json` via `--dart-define-from-file` and are passed
  to CI as repository secrets. `env.json` is gitignored. Never commit real keys.

## For Contributors

- Never commit `env.json`, API keys, keystores, or signing credentials.
- Do not log secrets, PINs, or full wallet-related payloads.
- Keep `.github/workflows/build-apk.yml` permissions minimal when changing it.
- Run `flutter analyze` before opening a pull request that touches auth, storage,
  networking, or the wallet feature.
