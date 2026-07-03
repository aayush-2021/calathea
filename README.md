# Calathea Mutual Funds

A Flutter app that lists Indian mutual fund schemes and displays their NAV history, powered by the [api.mfapi.in](https://api.mfapi.in) public API.

## Prerequisites

- **Flutter SDK** `^3.12.2` – install via [flutter.dev](https://flutter.dev)
- **Dart** (bundled with Flutter)
- **Xcode** (iOS / macOS) or **Android Studio** (Android)
- A device, emulator, or simulator

## Setup

```bash
# 1. Install dependencies
flutter pub get

# 2. Generate Riverpod providers, Freezed models, and Retrofit client
dart run build_runner build

# 3. Verify everything compiles
dart analyze
```

## Running

```bash
flutter run
```

Select your target device when prompted. Supported platforms: Android, iOS, web, macOS, Linux, Windows.

## Test Credentials

| Field    | Value              |
|----------|--------------------|
| Email    | test@calathea.com  |
| Password | Test@123           |

Any other combination is rejected.

## App Walkthrough

### 1. Splash Screen
A brief loading screen shown at cold start while the stored auth token is read from secure storage.

### 2. Login
Enter the credentials above. Authentication is local-only (no backend) — a successful login writes a dummy token to `flutter_secure_storage` and navigates to the scheme list.

### 3. Scheme List
Fetches mutual fund schemes from `GET /mf` using server-side pagination (`limit`/`offset`). The list loads 100 items per page with infinite scroll — more items are fetched automatically as you scroll. Loaded items are cached (not re-fetched on navigation) and searchable by name. Each row shows the scheme name and code; tapping a row navigates to its detail page. Network errors show a retry-friendly error view.

### 4. Scheme Detail
Displays the NAV history from `GET /mf/{schemeCode}`. Supports optional date-range filtering via the **Filter by date range** button, which re-fetches data from the API for the selected window. The **Invest** button at the bottom opens a bottom sheet where you can enter an amount (minimum Rs. 100). On confirm, a success SnackBar is shown.

## Features

### Connectivity Check
The app includes a `ConnectivityCheck` service that verifies internet reachability by resolving `google.com` via `dart:io` `InternetAddress.lookup`. It's available as a Riverpod provider for any repository or screen to use:

```dart
final check = ref.read(connectivityCheckProvider);
if (!await check.isConnected()) throw const Failure.network();
```

### Architecture

```
lib/
├── core/                          # Shared infrastructure
│   ├── error/                     # Failure sealed class + mapper
│   ├── network/                   # Dio client, Retrofit API client, ConnectivityCheck, providers
│   ├── routing/                   # GoRouter with auth redirect
│   ├── storage/                   # SecureStorageService wrapper
│   ├── theme/                     # Material 3 theme
│   ├── utils/                     # Debouncer
│   └── widgets/                   # LoadingView, ErrorView
└── features/                      # Feature modules
    ├── auth/                      # Login (no real backend)
    │   ├── application/           # Providers (auth state, controller)
    │   ├── data/                  # AuthRepository + hardcoded credentials
    │   ├── domain/                # Validators
    │   └── presentation/          # Login screen + form widget
    ├── scheme_list/               # Scheme catalog with search
    │   ├── application/           # Providers (list fetch, search query)
    │   ├── data/                  # SchemeListRepository
    │   ├── domain/                # MutualFundScheme model, filter function
    │   └── presentation/          # Scheme list screen, search bar, list tile
    └── scheme_detail/             # NAV history + invest
        ├── application/           # SchemeDetailProvider
        ├── data/                  # SchemeDetailRepository
        ├── domain/                # SchemeDetail, NavEntry models, validators
        └── presentation/          # Detail screen, NAV list tile, invest sheet
```

**State management:** Riverpod (code-generated providers)
**Networking:** Dio + Retrofit
**Models:** Freezed + json_serializable
**Navigation:** GoRouter (auth redirect via secure token)

## Tests

```bash
flutter test
```

Tests cover all domain logic (validators, search filtering, NAV parsing), repositories (with mock API client), and a login screen smoke test.

## Code Generation

After modifying providers, models, or the API client, regenerate:

```bash
dart run build_runner build
```

To watch for changes:

```bash
dart run build_runner watch
```

## API Reference

| Endpoint | Description |
|----------|-------------|
| `GET /mf` | List all mutual fund schemes |
| `GET /mf/{schemeCode}` | NAV history for a specific scheme |
