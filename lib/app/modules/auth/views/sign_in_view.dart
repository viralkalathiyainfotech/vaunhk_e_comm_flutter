import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../controllers/auth_controller.dart';

/// Unified Sign up & Sign In matching Figma `3617:99699` pixel-for-pixel.
class SignInView extends GetView<AuthController> {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      body: SafeArea(
        child: ResponsiveContainer(
          maxWidth: 460,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
            child: Obx(() {
              final isEmail = controller.useEmailAuth.value;
              final err = controller.inputError.value;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (Navigator.of(context).canPop()) {
                                Get.back<void>();
                              } else {
                                Get.offNamed<void>(Routes.onboarding);
                              }
                            },
                            child: Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: AppColors.bgCanvas,
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: AppColors.borderSubtle),
                              ),
                              alignment: Alignment.center,
                              child: const CustomIcon(
                                AppIcons.arrowLeft,
                                size: 28,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          Text(
                            'WELCOME TO VAUNHK',
                            style: AppTextStyles.uiEyebrowItalic.copyWith(
                              fontSize: 24,
                              height: 28 / 24,
                              letterSpacing: -0.1,
                              color: AppColors.brandPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isEmail
                                ? 'Enter Email Address'
                                : 'Enter Mobile Number Screen',
                            style: AppTextStyles.displayH2.copyWith(
                              fontSize: AppResponsive.isSmallMobile(context)
                                  ? 36
                                  : 46,
                              height: 1.04,
                              fontWeight: FontWeight.w700,
                              color: onSurface,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            isEmail ? 'Email Address' : 'Mobile Number',
                            style: AppTextStyles.paragraphDefault.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 56,
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            decoration: BoxDecoration(
                              color: AppColors.bgCanvas,
                              borderRadius: AppRadius.input,
                              border: Border.all(
                                color: err.isNotEmpty
                                    ? AppColors.stateError
                                    : AppColors.borderSubtle,
                              ),
                            ),
                            child: Row(
                              children: [
                                if (!isEmail) ...[
                                  DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: controller.countryCode.value,
                                      icon: const SizedBox.shrink(),
                                      style: AppTextStyles.paragraphSmall
                                          .copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                      items: AuthController.countryCodes
                                          .map(
                                            (c) => DropdownMenuItem(
                                              value: c,
                                              child: Text(c),
                                            ),
                                          )
                                          .toList(),
                                      onChanged: (v) {
                                        if (v != null) {
                                          controller.countryCode.value = v;
                                        }
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                ],
                                Expanded(
                                  child: TextField(
                                    controller: controller.identifierController,
                                    keyboardType: isEmail
                                        ? TextInputType.emailAddress
                                        : TextInputType.phone,
                                    onChanged: (_) {
                                      if (controller.inputError.isNotEmpty) {
                                        controller.inputError.value = '';
                                      }
                                    },
                                    style:
                                        AppTextStyles.paragraphDefault.copyWith(
                                      fontSize: 15,
                                      color: onSurface,
                                    ),
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                      filled: false,
                                      contentPadding: EdgeInsets.zero,
                                      hintText: isEmail
                                          ? 'alexandra@vaunhk.com'
                                          : '',
                                      hintStyle: AppTextStyles.paragraphSmall
                                          .copyWith(color: AppColors.textMuted),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (err.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              err,
                              style: AppTextStyles.paragraphMicro.copyWith(
                                color: AppColors.stateError,
                              ),
                            ),
                          ],
                          const SizedBox(height: 12),
                          GestureDetector(
                            onTap: controller.toggleAuthMethod,
                            child: Text(
                              isEmail
                                  ? 'Use mobile number'
                                  : 'Use email address',
                              style:
                                  AppTextStyles.paragraphSmallMedium.copyWith(
                                color: AppColors.textSecondary,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 56,
                    child: CustomButton(
                      label: 'SEND OTP',
                      onPressed: controller.submitSignIn,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 4,
                    children: [
                      Text(
                        'By continuing, you agree to our',
                        style: AppTextStyles.paragraphSmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Get.toNamed<void>(
                          Routes.legal,
                          arguments: 'Terms & Conditions',
                        ),
                        child: Text(
                          'Terms of Use',
                          style: AppTextStyles.paragraphSmallBold.copyWith(
                            color: onSurface,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
