import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_image.dart';
import '../controllers/auth_controller.dart';

/// Post-auth full-bleed welcome experience matching Figma `3681:38076` pixel-for-pixel.
class WelcomeView extends StatefulWidget {
  const WelcomeView({super.key});

  @override
  State<WelcomeView> createState() => _WelcomeViewState();
}

class _WelcomeViewState extends State<WelcomeView> {
  Timer? _autoEnterTimer;

  @override
  void initState() {
    super.initState();
    _autoEnterTimer = Timer(const Duration(milliseconds: 2200), () {
      if (mounted) {
        Get.find<AuthController>().continueToApp();
      }
    });
  }

  @override
  void dispose() {
    _autoEnterTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.textPrimary,
      body: GestureDetector(
        onTap: () {
          _autoEnterTimer?.cancel();
          Get.find<AuthController>().continueToApp();
        },
        behavior: HitTestBehavior.opaque,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const CustomImage(
              AppImages.welcomeBackdrop,
              fit: BoxFit.cover,
            ),
            const Center(
              child: CustomIcon(
                AppIcons.logoWatermark,
                width: 200,
                height: 36,
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'EXPERIENCE VAUNHK',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.displayH4.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textOnBrand,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Discover premium fashion crafted for your unique style.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.paragraphSmall.copyWith(
                        color: AppColors.textOnBrand,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
