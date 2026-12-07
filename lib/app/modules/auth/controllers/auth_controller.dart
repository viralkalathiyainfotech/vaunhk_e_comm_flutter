import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_validators.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../routes/app_routes.dart';

class AuthController extends GetxController {
  AuthController(this._authRepository);

  final AuthRepository _authRepository;

  final TextEditingController identifierController = TextEditingController();
  final RxString countryCode = '+91'.obs;
  final RxBool useEmailAuth = false.obs;
  final RxString inputError = ''.obs;
  final RxString otpCode = ''.obs;
  final RxBool otpError = false.obs;
  final RxString otpErrorMessage = ''.obs;
  final RxInt resendSeconds = 42.obs;
  final RxBool isSubmitting = false.obs;

  Timer? _resendTimer;

  static const List<String> countryCodes = ['+91', '+1', '+44', '+33', '+39', '+81'];

  String get formattedDestination {
    final val = identifierController.text.trim();
    if (val.isEmpty) return '${countryCode.value} 9876543210';
    if (useEmailAuth.value || val.contains('@')) return val;
    return '${countryCode.value} $val';
  }

  String get formattedTimer {
    final s = resendSeconds.value.toString().padLeft(2, '0');
    return '00:$s';
  }

  void toggleAuthMethod() {
    useEmailAuth.value = !useEmailAuth.value;
    inputError.value = '';
    identifierController.clear();
  }

  void submitSignIn() {
    final val = identifierController.text.trim();
    if (val.isNotEmpty) {
      final err = useEmailAuth.value
          ? AppValidators.email(val)
          : AppValidators.phone(val);
      if (err != null) {
        inputError.value = err;
        return;
      }
    }
    inputError.value = '';
    otpCode.value = '';
    otpError.value = false;
    otpErrorMessage.value = '';
    _startResendCountdown();
    Get.toNamed<void>(Routes.otp);
  }

  void onOtpChanged(String value) {
    otpCode.value = value;
    if (otpError.value) {
      otpError.value = false;
      otpErrorMessage.value = '';
    }
  }

  void verifyOtp() {
    final code = otpCode.value.trim();
    if (!_authRepository.verifyOtp(code)) {
      otpError.value = true;
      otpErrorMessage.value = code.length < 6
          ? 'Please enter the 6-digit verification code.'
          : 'Invalid verification code. Try 123456.';
      return;
    }
    otpError.value = false;
    otpErrorMessage.value = '';
    _authRepository.completeSignIn(identifierController.text);
    _resendTimer?.cancel();
    Get.offAllNamed<void>(Routes.welcome);
  }

  void resendOtp() {
    if (resendSeconds.value > 0) return;
    _startResendCountdown();
    Get.snackbar(
      'Verification Code Sent',
      'A fresh 6-digit code was dispatched to $formattedDestination',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _startResendCountdown() {
    _resendTimer?.cancel();
    resendSeconds.value = 42;
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendSeconds.value <= 1) {
        resendSeconds.value = 0;
        timer.cancel();
      } else {
        resendSeconds.value--;
      }
    });
  }

  void continueToApp() {
    Get.offAllNamed<void>(Routes.mainShell);
  }

  @override
  void onClose() {
    _resendTimer?.cancel();
    identifierController.dispose();
    super.onClose();
  }
}
