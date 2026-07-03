import 'package:calathea/core/storage/secure_storage_service.dart';
import 'package:calathea/core/routing/route_paths.dart';
import 'package:calathea/features/auth/application/auth_provider.dart';
import 'package:calathea/features/auth/data/auth_credentials.dart';
import 'package:calathea/features/auth/data/auth_repository.dart';
import 'package:calathea/features/auth/presentation/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

/// In-memory stand-in for [SecureStorageService] so tests never touch the
/// real platform channel (flutter_secure_storage has no test-mode backend).
class _InMemorySecureStorageService implements SecureStorageService {
  String? _token;

  @override
  Future<String?> readToken() async => _token;

  @override
  Future<void> writeToken(String token) async => _token = token;

  @override
  Future<void> deleteToken() async => _token = null;
}

Future<void> _pumpLoginScreen(WidgetTester tester) async {
  final authRepository = AuthRepository(_InMemorySecureStorageService());
  final router = GoRouter(
    initialLocation: RoutePaths.login,
    routes: [
      GoRoute(
        path: RoutePaths.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.schemeList,
        builder: (context, state) => const Scaffold(body: Text('Schemes')),
      ),
    ],
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [authRepositoryProvider.overrideWithValue(authRepository)],
      child: MaterialApp.router(routerConfig: router),
    ),
  );
}

void main() {
  testWidgets('shows a validation error for a malformed email, no navigation',
      (tester) async {
    await _pumpLoginScreen(tester);

    await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'not-an-email');
    await tester.enterText(find.widgetWithText(TextFormField, 'Password'), 'Test@123');
    await tester.tap(find.widgetWithText(FilledButton, 'Log in'));
    await tester.pumpAndSettle();

    expect(find.text('Enter a valid email address'), findsOneWidget);
    expect(find.text('Schemes'), findsNothing);
  });

  testWidgets('shows an inline error for wrong credentials, no crash',
      (tester) async {
    await _pumpLoginScreen(tester);

    await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'wrong@example.com');
    await tester.enterText(find.widgetWithText(TextFormField, 'Password'), 'wrong');
    await tester.tap(find.widgetWithText(FilledButton, 'Log in'));
    await tester.pumpAndSettle();

    expect(find.text('Invalid email or password'), findsOneWidget);
    expect(find.text('Schemes'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('navigates to the scheme list on correct credentials',
      (tester) async {
    await _pumpLoginScreen(tester);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      AuthCredentials.validEmail,
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      AuthCredentials.validPassword,
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Log in'));
    await tester.pumpAndSettle();

    expect(find.text('Schemes'), findsOneWidget);
  });
}
