import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_images.dart';
import '../../../routes/app_routes.dart';
import '../../account/controllers/account_controller.dart';
import '../../main_shell/controllers/main_shell_controller.dart';

class OnboardingSlide {
  const OnboardingSlide({
    required this.title,
    required this.description,
    required this.imageAsset,
  });

  final String title;
  final String description;
  final String imageAsset;
}

class SplashController extends GetxController {
  final PageController pageController = PageController();
  final RxInt currentPage = 0.obs;
  Timer? _splashTimer;

  static const List<OnboardingSlide> slides = [
    OnboardingSlide(
      title: 'Discover Your Signature Style',
      description:
          'Explore timeless fashion and curated collections that reflect your unique personality.',
      imageAsset: AppImages.onboarding1,
    ),
    OnboardingSlide(
      title: 'Find Your Perfect Look',
      description:
          'Explore our exclusive collections and discover timeless styles that elevate your look for every occasion.',
      imageAsset: AppImages.onboarding2,
    ),
    OnboardingSlide(
      title: 'Luxury in Every Detail',
      description:
          'Experience premium fashion, timeless elegance, and effortless shopping, all in one place.',
      imageAsset: AppImages.onboarding3,
    ),
  ];

  void startSplashSequence() {
    _splashTimer?.cancel();
    _splashTimer = Timer(const Duration(milliseconds: 1600), () {
      if (Get.currentRoute == Routes.splash) {
        Get.offNamed<void>(Routes.onboarding);
      }
    });
    _checkLostCameraPhoto();
  }

  Future<void> _checkLostCameraPhoto() async {
    if (!Get.isRegistered<AccountController>()) return;
    final recovered =
        await Get.find<AccountController>().recoverLostCameraImage();
    if (isClosed || !recovered) return;
    _splashTimer?.cancel();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (isClosed || Get.currentRoute != Routes.splash) return;
      await Get.offNamed<void>(Routes.mainShell);
      if (Get.isRegistered<MainShellController>()) {
        Get.find<MainShellController>().switchTab(4);
      }
      await Get.toNamed<void>(Routes.editAccount);
    });
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void onGetStarted() {
    if (currentPage.value < slides.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    } else {
      Get.offNamed<void>(Routes.signIn);
    }
  }

  void skipToSignIn() {
    Get.offNamed<void>(Routes.signIn);
  }

  @override
  void onClose() {
    _splashTimer?.cancel();
    pageController.dispose();
    super.onClose();
  }
}
