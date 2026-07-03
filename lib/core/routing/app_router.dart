import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/application/auth_provider.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/scheme_detail/presentation/scheme_detail_screen.dart';
import '../../features/scheme_list/presentation/scheme_list_screen.dart';
import 'route_paths.dart';
import 'splash_screen.dart';

part 'app_router.g.dart';

/// A tiny [ChangeNotifier] used purely to make [GoRouter] re-run its
/// `redirect` callback whenever [authTokenProvider] transitions between
/// loading/data states — go_router only re-evaluates redirects on
/// navigation or when its `refreshListenable` fires.
class _AuthRefreshNotifier extends ChangeNotifier {
  void notify() => notifyListeners();
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final refreshNotifier = _AuthRefreshNotifier();
  ref.listen(authTokenProvider, (_, _) => refreshNotifier.notify());
  ref.onDispose(refreshNotifier.dispose);

  return GoRouter(
    initialLocation: RoutePaths.splash,
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final authState = ref.read(authTokenProvider);
      final location = state.matchedLocation;

      if (authState.isLoading) {
        return location == RoutePaths.splash ? null : RoutePaths.splash;
      }

      final hasToken = authState.value != null;
      if (!hasToken) {
        return location == RoutePaths.login ? null : RoutePaths.login;
      }

      final atGateRoute =
          location == RoutePaths.splash || location == RoutePaths.login;
      return atGateRoute ? RoutePaths.schemeList : null;
    },
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePaths.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.schemeList,
        builder: (context, state) => const SchemeListScreen(),
      ),
      GoRoute(
        path: RoutePaths.schemeDetail,
        builder: (context, state) {
          final schemeCode = int.parse(state.pathParameters['schemeCode']!);
          return SchemeDetailScreen(schemeCode: schemeCode);
        },
      ),
    ],
  );
}
