/// The assignment explicitly does not require real authentication: any
/// successful "login" just needs to store a dummy token. This is the one
/// hardcoded credential pair that is treated as valid, and the dummy token
/// value written to secure storage on success. Both are documented in the
/// README as required by the assignment.
class AuthCredentials {
  AuthCredentials._();

  static const validEmail = 'test@calathea.com';
  static const validPassword = 'Test@123';
  static const dummyToken = 'calathea-dummy-token';
}
