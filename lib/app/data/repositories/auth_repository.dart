import '../models/user_model.dart';
import '../providers/local_data_provider.dart';

/// Handles local sign-in, OTP verification, email update verification, and session logout.
class AuthRepository {
  AuthRepository(this._provider);

  final LocalDataProvider _provider;
  static const String validMockOtp = '123456';

  bool verifyOtp(String code) {
    final cleaned = code.trim();
    return cleaned.length == 6 && RegExp(r'^\d{6}$').hasMatch(cleaned) && cleaned != '000000';
  }

  UserModel completeSignIn(String contact) {
    final current = _provider.getUser();
    if (contact.contains('@')) {
      final updated = current.copyWith(email: contact.trim());
      _provider.saveUser(updated);
      return updated;
    }
    if (contact.trim().isNotEmpty) {
      final updated = current.copyWith(phoneNumber: contact.trim());
      _provider.saveUser(updated);
      return updated;
    }
    return current;
  }
}
