import 'package:calathea/core/storage/secure_storage_service.dart';
import 'package:calathea/features/auth/data/auth_credentials.dart';
import 'package:calathea/features/auth/data/auth_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSecureStorageService extends Mock implements SecureStorageService {}

void main() {
  late MockSecureStorageService secureStorage;
  late AuthRepository repository;

  setUp(() {
    secureStorage = MockSecureStorageService();
    when(() => secureStorage.writeToken(any())).thenAnswer((_) async {});
    repository = AuthRepository(secureStorage);
  });

  group('AuthRepository.login', () {
    test('stores the dummy token and returns true for correct credentials',
        () async {
      final result = await repository.login(
        email: AuthCredentials.validEmail,
        password: AuthCredentials.validPassword,
      );

      expect(result, isTrue);
      verify(
        () => secureStorage.writeToken(AuthCredentials.dummyToken),
      ).called(1);
    });

    test('returns false and writes nothing for an incorrect password',
        () async {
      final result = await repository.login(
        email: AuthCredentials.validEmail,
        password: 'wrong-password',
      );

      expect(result, isFalse);
      verifyNever(() => secureStorage.writeToken(any()));
    });

    test('returns false and writes nothing for an unrecognized email',
        () async {
      final result = await repository.login(
        email: 'someone-else@example.com',
        password: AuthCredentials.validPassword,
      );

      expect(result, isFalse);
      verifyNever(() => secureStorage.writeToken(any()));
    });
  });
}
