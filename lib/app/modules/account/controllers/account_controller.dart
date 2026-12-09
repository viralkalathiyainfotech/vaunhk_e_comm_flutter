import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_validators.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../routes/app_routes.dart';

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
  final TextEditingController confirmFirstNameCtrl = TextEditingController();
  final TextEditingController newEmailCtrl = TextEditingController();

  final RxString selectedGender = ''.obs;
  final RxString selectedDob = ''.obs;

  final RxInt emailStep = 0.obs; // 0 = input, 1 = OTP
  final RxString emailError = ''.obs;
  final RxString emailOtpCode = ''.obs;
  final RxBool emailOtpError = false.obs;
  final RxInt resendSeconds = 42.obs;
  final RxBool isUploadingPhoto = false.obs;
  final ImagePicker _imagePicker = ImagePicker();
  Timer? _resendTimer;

  @override
  void onInit() {
    super.onInit();
    final loaded = _userRepository.fetchProfile();
    user.value = loaded;
    firstNameCtrl = TextEditingController(text: loaded.firstName);
    lastNameCtrl = TextEditingController(text: loaded.lastName);
    phoneCtrl = TextEditingController(text: loaded.phoneNumber);
    locationCtrl = TextEditingController(text: loaded.location);
    selectedGender.value = loaded.gender;
    selectedDob.value = loaded.dateOfBirth;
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
      gender: selectedGender.value,
      dateOfBirth: selectedDob.value,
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

  void stopResendTimer() {
    _resendTimer?.cancel();
    _resendTimer = null;
  }

  void resetEmailFlow() {
    stopResendTimer();
    emailStep.value = 0;
    emailError.value = '';
    emailOtpCode.value = '';
    emailOtpError.value = false;
    resendSeconds.value = 42;
    confirmFirstNameCtrl.text = firstNameCtrl.text.trim();
    newEmailCtrl.clear();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    resendSeconds.value = 42;
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendSeconds.value <= 0) {
        timer.cancel();
      } else {
        resendSeconds.value--;
      }
    });
  }

  void resendEmailCode() {
    if (resendSeconds.value > 0) return;
    _startResendTimer();
  }

  void submitNewEmail() {
    final val = newEmailCtrl.text.trim();
    final err = AppValidators.email(val);
    if (err != null) {
      emailError.value = 'Enter a valid email address.';
      return;
    }
    if (val.toLowerCase() == user.value.email.toLowerCase()) {
      emailError.value = 'Please enter a different email address.';
      return;
    }
    emailError.value = '';
    emailStep.value = 1;
    _startResendTimer();
  }

  bool verifyEmailOtp() {
    if (!_authRepository.verifyOtp(emailOtpCode.value)) {
      emailOtpError.value = true;
      return false;
    }
    _resendTimer?.cancel();
    emailOtpError.value = false;
    final nextFirst = confirmFirstNameCtrl.text.trim();
    final updated = user.value.copyWith(
      firstName: nextFirst.isNotEmpty ? nextFirst : user.value.firstName,
      email: newEmailCtrl.text.trim(),
    );
    if (nextFirst.isNotEmpty) {
      firstNameCtrl.text = nextFirst;
    }
    _userRepository.updateProfile(updated);
    user.value = updated;
    return true;
  }

  void _showSafeNotice(
    String title,
    String message, {
    bool darkTheme = true,
  }) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        if (Get.context == null || Get.isSnackbarOpen) return;
        Get.snackbar(
          title,
          message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: darkTheme ? AppColors.textPrimary : null,
          colorText: darkTheme ? AppColors.textOnBrand : null,
        );
      } catch (_) {}
    });
  }

  Future<bool> recoverLostCameraImage() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return false;
    }
    try {
      final response = await _imagePicker.retrieveLostData();
      if (response.isEmpty || response.file == null) return false;
      final bytes = await response.file!.readAsBytes();
      if (bytes.isEmpty) return false;
      final updated = user.value.copyWith(
        avatarBytes: bytes,
        avatarAsset: '',
      );
      _userRepository.updateProfile(updated);
      user.value = updated;
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> captureFromInAppCamera() async {
    if (isUploadingPhoto.value) return;
    isUploadingPhoto.value = true;
    try {
      // Free decoded studio catalog bitmaps before initializing the camera surface.
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();
      await Future<void>.delayed(const Duration(milliseconds: 120));
      final dynamic result = await Get.toNamed<dynamic>(Routes.cameraCapture);
      if (result is! Uint8List || result.isEmpty) return;
      _applyPickedAvatarBytes(result);
    } on PlatformException catch (e) {
      _showSafeNotice(
        'Camera Unavailable',
        e.message ?? 'Unable to open camera on this device.',
        darkTheme: false,
      );
    } catch (_) {
      _showSafeNotice(
        'Upload Failed',
        'Could not capture a profile photo. Please try again.',
        darkTheme: false,
      );
    } finally {
      isUploadingPhoto.value = false;
    }
  }

  Future<void> pickProfileImage(ImageSource source) async {
    if (isUploadingPhoto.value) return;
    isUploadingPhoto.value = true;
    try {
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();
      await Future<void>.delayed(const Duration(milliseconds: 120));
      final picked = await _imagePicker.pickImage(
        source: source,
        maxWidth: 960,
        maxHeight: 960,
        imageQuality: 85,
        requestFullMetadata: false,
      );
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      if (bytes.isEmpty) return;
      _applyPickedAvatarBytes(bytes);
    } on PlatformException catch (e) {
      _showSafeNotice(
        'Photo Unavailable',
        e.message ?? 'Unable to access media on this device.',
        darkTheme: false,
      );
    } catch (_) {
      _showSafeNotice(
        'Upload Failed',
        'Could not load the selected photo. Please try another.',
        darkTheme: false,
      );
    } finally {
      isUploadingPhoto.value = false;
    }
  }

  void _applyPickedAvatarBytes(Uint8List bytes) {
    final updated = user.value.copyWith(
      avatarBytes: bytes,
      avatarAsset: '',
    );
    _userRepository.updateProfile(updated);
    user.value = updated;
    _showSafeNotice(
      'Profile Photo Updated',
      'Your VAUNHK profile photo has been updated.',
    );
  }

  void selectPresetAvatar(String assetPath) {
    final updated = UserModel(
      id: user.value.id,
      firstName: user.value.firstName,
      lastName: user.value.lastName,
      email: user.value.email,
      phoneNumber: user.value.phoneNumber,
      countryCode: user.value.countryCode,
      location: user.value.location,
      gender: user.value.gender,
      dateOfBirth: user.value.dateOfBirth,
      avatarAsset: assetPath,
      avatarBytes: null,
      memberSince: user.value.memberSince,
      preferredCurrency: user.value.preferredCurrency,
      pushNotifications: user.value.pushNotifications,
      orderUpdates: user.value.orderUpdates,
      editorialDrops: user.value.editorialDrops,
      biometricAuth: user.value.biometricAuth,
      darkMode: user.value.darkMode,
    );
    _userRepository.updateProfile(updated);
    user.value = updated;
    _showSafeNotice(
      'Profile Photo Updated',
      'Atelier portrait applied to your profile.',
    );
  }

  void removeProfilePhoto() {
    final updated = user.value.copyWith(clearAvatar: true);
    _userRepository.updateProfile(updated);
    user.value = updated;
    _showSafeNotice(
      'Photo Removed',
      'Profile photo reset to default badge.',
    );
  }

  @override
  void onClose() {
    _resendTimer?.cancel();
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    phoneCtrl.dispose();
    locationCtrl.dispose();
    confirmFirstNameCtrl.dispose();
    newEmailCtrl.dispose();
    super.onClose();
  }
}
