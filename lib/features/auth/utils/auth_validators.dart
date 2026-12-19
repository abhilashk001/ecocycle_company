/// Shared form validators for login and company registration screens.
abstract final class AuthValidators {
  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _phoneRegex = RegExp(r'^\+?[\d\s\-()]{7,18}$');

  /// Validates that an identifier is either a valid email or phone number.
  static String? emailOrPhone(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter your email or phone';
    }
    if (trimmed.contains('@')) {
      return _emailRegex.hasMatch(trimmed)
          ? null
          : 'Please enter a valid email address';
    }
    return _phoneRegex.hasMatch(trimmed)
        ? null
        : 'Please enter a valid email or phone number';
  }

  /// Validates a business email address.
  static String? email(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter your business email';
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  /// Validates a contact phone number.
  static String? phone(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter your phone number';
    }
    if (!_phoneRegex.hasMatch(trimmed)) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  /// Validates a required text field with minimum length.
  static String? requiredField(
    String? value, {
    required String label,
    int minLength = 2,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter $label';
    }
    if (trimmed.length < minLength) {
      return '$label must be at least $minLength characters';
    }
    return null;
  }

  /// Validates password presence and minimum length.
  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) {
      return 'Please enter your password';
    }
    if (text.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  /// Validates confirmation password matches [original].
  static String? confirmPassword(String? value, String original) {
    final text = value ?? '';
    if (text.isEmpty) {
      return 'Please confirm your password';
    }
    if (text != original) {
      return 'Passwords do not match';
    }
    return null;
  }
}
