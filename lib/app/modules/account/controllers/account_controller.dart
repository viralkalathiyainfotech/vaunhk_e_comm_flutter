import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_validators.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/user_repository.dart';

class AccountController extends GetxController {
  AccountController(this._userRepository, this._authRepository);

  final UserRepository _userRepository;
  final AuthRepository _authRepository;

  final Rx<UserModel> user = const UserModel(
    id: 'usr-am-01',
    firstName: 'Alexandra',
    lastName: 'Morgan',
    email: 'alexandra.morgan@vaunhk.com',
    phoneNumber: '(416) 555-0194',
  ).obs;

  late final TextEditingController firstNameCtrl;
  late final TextEditingController lastNameCtrl;
  late final TextEditingController phoneCtrl;
  late final TextEditingController locationCtrl;
  final TextEditingController newEmailCtrl = TextEditingController();

  final RxInt emailStep = 0.obs; // 0 = input, 1 = OTP, 2 = verified
  final RxString emailError = ''.obs;
  final RxString emailOtpCode = ''.obs;
  final RxBool emailOtpError = false.obs;

  @override
  void onInit() {
    super.onInit();
    final loaded = _userRepository.fetchProfile();
    user.value = loaded;
    firstNameCtrl = TextEditingController(text: loaded.firstName);
    lastNameCtrl = TextEditingController(text: loaded.lastName);
    phoneCtrl = TextEditingController(text: loaded.phoneNumber);
    locationCtrl = TextEditingController(text: loaded.location);
  }

  void refreshProfile() {
    user.value = _userRepository.fetchProfile();
  }

  void saveProfileChanges() {
    final f = firstNameCtrl.text.trim();
    final l = lastNameCtrl.text.trim();
    if (f.isEmpty || l.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'First name and last name are required.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    final updated = user.value.copyWith(
      firstName: f,
      lastName: l,
      phoneNumber: phoneCtrl.text.trim(),
      location: locationCtrl.text.trim(),
    );
    _userRepository.updateProfile(updated);
    user.value = updated;
    Get.back<void>();
    Get.snackbar(
      'Profile Updated',
      'Your VAUNHK Atelier client details have been saved.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.textPrimary,
      colorText: AppColors.textOnBrand,
    );
  }

  void resetEmailFlow() {
    emailStep.value = 0;
    emailError.value = '';
    emailOtpCode.value = '';
    emailOtpError.value = false;
    newEmailCtrl.clear();
  }

  void submitNewEmail() {
    final val = newEmailCtrl.text.trim();
    final err = AppValidators.email(val);
    if (err != null) {
      emailError.value = err;
      return;
    }
    if (val.toLowerCase() == user.value.email.toLowerCase()) {
      emailError.value = 'Please enter a different email address.';
      return;
    }
    emailError.value = '';
    emailStep.value = 1;
  }

  void verifyEmailOtp() {
    if (!_authRepository.verifyOtp(emailOtpCode.value)) {
      emailOtpError.value = true;
      return;
    }
    emailOtpError.value = false;
    final updated = user.value.copyWith(email: newEmailCtrl.text.trim());
    _userRepository.updateProfile(updated);
    user.value = updated;
    emailStep.value = 2;
  }

  @override
  void onClose() {
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    phoneCtrl.dispose();
    locationCtrl.dispose();
    newEmailCtrl.dispose();
    super.onClose();
  }
}
