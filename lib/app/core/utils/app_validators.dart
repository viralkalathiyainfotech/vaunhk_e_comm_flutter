/// Centralized form & field validators for Auth, Profile, Address, and Payment forms.
abstract final class AppValidators {
  static String? requiredField(String? value, {String label = 'This field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  static String? emailOrPhone(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'Please enter your email address or mobile number';
    }
    final isEmail = RegExp(r'^[\w\.\-+]+@[\w\-]+\.[a-zA-Z]{2,}$').hasMatch(text);
    final digits = text.replaceAll(RegExp(r'[^\d]'), '');
    final isPhone = digits.length >= 10 && digits.length <= 15;
    if (!isEmail && !isPhone) {
      return 'Enter a valid email address or mobile number';
    }
    return null;
  }

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Email address is required';
    final valid = RegExp(r'^[\w\.\-+]+@[\w\-]+\.[a-zA-Z]{2,}$').hasMatch(text);
    if (!valid) return 'Please enter a valid email address';
    return null;
  }

  static String? phone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'[^\d]'), '');
    if (digits.isEmpty) return 'Phone number is required';
    if (digits.length < 10 || digits.length > 15) {
      return 'Enter a valid 10-digit phone number';
    }
    return null;
  }

  static String? cardNumber(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\s+'), '');
    if (digits.isEmpty) return 'Card number is required';
    if (digits.length < 13 || digits.length > 19 || !RegExp(r'^\d+$').hasMatch(digits)) {
      return 'Enter a valid card number';
    }
    return null;
  }

  static String? expiryDate(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Expiry date is required';
    if (!RegExp(r'^(0[1-9]|1[0-2])\/\d{2}$').hasMatch(text)) {
      return 'Use MM/YY format';
    }
    return null;
  }

  static String? cvv(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'CVV is required';
    if (!RegExp(r'^\d{3,4}$').hasMatch(text)) {
      return 'Enter 3 or 4 digit CVV';
    }
    return null;
  }

  static String? postalCode(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Postal code is required';
    if (text.length < 4) return 'Enter a valid postal code';
    return null;
  }
}
