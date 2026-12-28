class Validators {
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+\-]+@([a-zA-Z0-9\-]+\.)+[a-zA-Z]{2,}$',
  );

  static String? validateEmpty(String? value, {String? message}) {
    if (value == null || value.trim().isEmpty) {
      return message ?? 'This field is required';
    }
    return null;
  }

  static String? validateName(
    String? value, {
    String? message,
    String? emptyMessage,
    String? minLengthMessage,
  }) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return emptyMessage ?? message ?? 'This field is required';
    } else if (trimmed.length < 2) {
      return minLengthMessage ??
          message ??
          'Name must be at least 2 characters';
    }
    return null;
  }

  static String? validatePassword(
    String? value, {
    int minLength = 8,
    String? emptyMessage,
    String? minLengthMessage,
  }) {
    if (value == null || value.trim().isEmpty) {
      return emptyMessage ??
          minLengthMessage ??
          'Password must be at least $minLength characters';
    }
    if (value.length < minLength) {
      return minLengthMessage ??
          'Password must be at least $minLength characters';
    }
    return null;
  }

  static String? validateEmail(
    String? value, {
    String? emptyMessage,
    String? invalidMessage,
  }) {
    final val = value?.trim();
    if (val == null || val.isEmpty) {
      return emptyMessage ?? 'Email is required';
    }
    if (!_emailRegex.hasMatch(val)) {
      return invalidMessage ?? 'Please enter a valid email address';
    }
    return null;
  }

  static String? validatePhone(
    String? value, {
    String? emptyMessage,
    String? invalidMessage,
  }) {
    final val = value?.trim();
    if (val == null || val.isEmpty) {
      return emptyMessage ?? 'Please enter phone number';
    }
    final digitCount = val.replaceAll(RegExp(r'\D'), '').length;
    if (digitCount < 8 ||
        !RegExp(r'^[+]*[(]?[0-9]{1,4}[)]?[-\s./0-9]*$').hasMatch(val)) {
      return invalidMessage ?? 'Please enter a valid phone number';
    }
    return null;
  }

  static String? validatePasswordConfirm(
    String? value,
    String? pass, {
    String? emptyMessage,
    String? mismatchMessage,
    String? message,
  }) {
    if (value?.trim().isEmpty ?? true) {
      return emptyMessage ?? message ?? 'This field is required';
    } else if (value != pass) {
      return mismatchMessage ?? message ?? 'Passwords do not match';
    }
    return null;
  }
}
