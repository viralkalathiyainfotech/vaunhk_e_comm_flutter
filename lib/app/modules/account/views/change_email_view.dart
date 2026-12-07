import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../controllers/account_controller.dart';

/// Multi-step Email Update + OTP + Verification screen matching Figma email change flow.
class ChangeEmailView extends GetView<AccountController> {
  const ChangeEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      appBar: const CustomAppBar(title: 'Change Email Address'),
      body: ResponsiveContainer(
        maxWidth: 480,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Obx(() {
            final step = controller.emailStep.value;
            if (step == 0) {
              final err = controller.emailError.value;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'UPDATE CLIENT EMAIL',
                    style: AppTextStyles.uiEyebrowItalic,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Enter New Email Address',
                    style: AppTextStyles.headingLg.copyWith(color: onSurface),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Current email: ${controller.user.value.email}',
                    style: AppTextStyles.paragraphSmall,
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    label: 'NEW EMAIL ADDRESS',
                    hintText: 'client@domain.com',
                    controller: controller.newEmailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    errorText: err.isEmpty ? null : err,
                  ),
                  const SizedBox(height: 24),
                  CustomButton(
                    label: 'Send Verification Code',
                    onPressed: controller.submitNewEmail,
                  ),
                ],
              );
            }

            if (step == 1) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'VERIFY NEW EMAIL',
                    style: AppTextStyles.uiEyebrowItalic,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Enter 6-Digit Code',
                    style: AppTextStyles.headingLg.copyWith(color: onSurface),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Enter any 6 digits (e.g. 123456) sent to ${controller.newEmailCtrl.text.trim()}.',
                    style: AppTextStyles.paragraphSmall,
                  ),
                  const SizedBox(height: 24),
                  CustomOtpField(
                    hasError: controller.emailOtpError.value,
                    onChanged: (v) {
                      controller.emailOtpCode.value = v;
                      controller.emailOtpError.value = false;
                    },
                  ),
                  if (controller.emailOtpError.value) ...[
                    const SizedBox(height: 10),
                    Text(
                      'Invalid 6-digit verification code.',
                      style: AppTextStyles.paragraphMicro.copyWith(
                        color: AppColors.stateError,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  CustomButton(
                    label: 'Verify Email',
                    onPressed: controller.verifyEmailOtp,
                  ),
                ],
              );
            }

            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CustomIcon(AppIcons.circleCheck, size: 48),
                  const SizedBox(height: 16),
                  Text(
                    'Email Address Updated',
                    style: AppTextStyles.headingMd.copyWith(color: onSurface),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    controller.user.value.email,
                    style: AppTextStyles.paragraphSmallBold.copyWith(
                      color: AppColors.brandPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  CustomButton(
                    label: 'Done',
                    onPressed: () => Get.back<void>(),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
