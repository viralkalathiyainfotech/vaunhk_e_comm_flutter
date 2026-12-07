import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../routes/app_routes.dart';

class SettingsController extends GetxController {
  SettingsController(this._userRepository);

  final UserRepository _userRepository;
  final Rx<UserModel> user = const UserModel(
    id: 'usr-am-01',
    firstName: 'Alexandra',
    lastName: 'Morgan',
    email: 'alexandra.morgan@vaunhk.com',
    phoneNumber: '(416) 555-0194',
  ).obs;

  @override
  void onInit() {
    super.onInit();
    refreshUser();
  }

  void refreshUser() {
    user.value = _userRepository.fetchProfile();
  }

  void togglePushNotifications(bool val) {
    final updated = user.value.copyWith(pushNotifications: val);
    _update(updated);
  }

  void toggleOrderUpdates(bool val) {
    final updated = user.value.copyWith(orderUpdates: val);
    _update(updated);
  }

  void toggleEditorialDrops(bool val) {
    final updated = user.value.copyWith(editorialDrops: val);
    _update(updated);
  }

  void toggleBiometricAuth(bool val) {
    final updated = user.value.copyWith(biometricAuth: val);
    _update(updated);
  }

  void toggleDarkMode(bool val) {
    final updated = user.value.copyWith(darkMode: val);
    _update(updated);
    Get.changeThemeMode(val ? ThemeMode.dark : ThemeMode.light);
  }

  void _update(UserModel updated) {
    user.value = updated;
    _userRepository.updateProfile(updated);
  }

  void logout() {
    Get.snackbar(
      'Signed Out',
      'Your VAUNHK session has ended safely.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.textPrimary,
      colorText: AppColors.textOnBrand,
    );
    Get.offAllNamed<void>(Routes.signIn);
  }
}
