final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

/// Spaces around the email are ignored, because phone keyboards add them.
String? validateEmail(String? value) {
  final String email = (value ?? '').trim();
  if (email.isEmpty) {
    return 'Enter your email';
  }
  if (!_emailPattern.hasMatch(email)) {
    return 'Enter a valid email, like name@example.com';
  }
  return null;
}

/// Firebase needs at least 6 characters.
String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Enter your password';
  }
  if (value.length < 6) {
    return 'Use at least 6 characters';
  }
  return null;
}
