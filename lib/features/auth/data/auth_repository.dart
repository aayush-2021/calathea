import '../../../core/storage/secure_storage_service.dart';
import 'auth_credentials.dart';

/// Handles the app's dummy login: checks the submitted credentials against
/// the one hardcoded valid pair, and reads/writes the resulting token from
/// secure storage. There is no real backend involved, per the assignment.
class AuthRepository {
  AuthRepository(this._secureStorage);

  final SecureStorageService _secureStorage;

  /// Returns `true` and persists the dummy token if [email]/[password]
  /// match the hardcoded credentials; returns `false` and writes nothing
  /// otherwise.
  Future<bool> login({required String email, required String password}) async {
    final isValid = email.trim() == AuthCredentials.validEmail &&
        password == AuthCredentials.validPassword;

    if (!isValid) return false;

    await _secureStorage.writeToken(AuthCredentials.dummyToken);
    return true;
  }

  Future<String?> readToken() => _secureStorage.readToken();

  Future<void> logout() => _secureStorage.deleteToken();
}
