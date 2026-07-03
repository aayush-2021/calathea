import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/storage/secure_storage_service.dart';
import '../data/auth_repository.dart';

part 'auth_provider.g.dart';

@Riverpod(keepAlive: true)
SecureStorageService secureStorageService(Ref ref) => SecureStorageService();

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) =>
    AuthRepository(ref.watch(secureStorageServiceProvider));

/// The persisted auth token, read once at startup. `go_router`'s redirect
/// logic watches this to decide whether to land on /login or /schemes, and
/// it's invalidated after a successful login so that redirect re-evaluates.
@Riverpod(keepAlive: true)
Future<String?> authToken(Ref ref) {
  return ref.watch(authRepositoryProvider).readToken();
}

/// Drives the login screen's submit button: tracks in-flight/error state
/// for the login attempt itself (distinct from [authTokenProvider], which
/// tracks the persisted session).
@riverpod
class AuthController extends _$AuthController {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<bool> login({required String email, required String password}) async {
    state = const AsyncLoading();
    try {
      final success = await ref
          .read(authRepositoryProvider)
          .login(email: email, password: password);
      state = const AsyncData(null);
      if (success) {
        ref.invalidate(authTokenProvider);
      }
      return success;
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      return false;
    }
  }
}
