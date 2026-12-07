import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_image.dart';
import '../controllers/splash_controller.dart';

/// 3-slide editorial onboarding matching Figma frames `3536:37613`, `3658:3775`, `3658:3808`.
class OnboardingView extends GetView<SplashController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.textPrimary,
      body: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: controller.pageController,
            onPageChanged: controller.onPageChanged,
            itemCount: SplashController.slides.length,
            itemBuilder: (context, index) {
              final slide = SplashController.slides[index];
              return Stack(
                fit: StackFit.expand,
                children: [
                  CustomImage(
                    slide.imageAsset,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.30, 0.90],
                        colors: [
                          Color(0x00000000),
                          Color(0xFF000000),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: TextButton(
                      onPressed: controller.skipToSignIn,
                      child: Text(
                        'SKIP',
                        style: AppTextStyles.uiButtonSm.copyWith(
                          color: AppColors.textOnBrand.withValues(alpha: 0.85),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Obx(() {
                      final idx = controller.currentPage.value;
                      final slide = SplashController.slides[idx];
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            slide.title,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.displayH4.copyWith(
                              color: AppColors.textOnBrand,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            slide.description,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.paragraphDefault.copyWith(
                              color: AppColors.textMuted,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              SplashController.slides.length,
                              (dotIdx) {
                                final active = dotIdx == idx;
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 220),
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 2),
                                  width: active ? 16 : 7,
                                  height: 7,
                                  decoration: BoxDecoration(
                                    color: active
                                        ? AppColors.bgSurface
                                        : AppColors.textSecondary,
                                    borderRadius: AppRadius.full,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            height: 56,
                            child: CustomButton(
                              label: 'GET STARTED',
                              onPressed: controller.onGetStarted,
                              variant: CustomButtonVariant.primary,
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
