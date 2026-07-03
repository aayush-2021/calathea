final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

/// Returns a validation error message, or `null` if [value] is a
/// well-formed email address.
String? validateEmail(String? value) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) return 'Email is required';
  if (!_emailRegex.hasMatch(trimmed)) return 'Enter a valid email address';
  return null;
}

/// Returns a validation error message, or `null` if [value] is non-empty.
String? validatePassword(String? value) {
  if (value == null || value.isEmpty) return 'Password is required';
  return null;
}
