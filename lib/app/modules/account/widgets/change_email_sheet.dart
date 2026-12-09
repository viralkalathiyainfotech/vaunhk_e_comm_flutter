import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../controllers/account_controller.dart';

/// Two-step Change Email Address bottom sheet matching Figma (`3801:44707` & `4207:104691`).
class ChangeEmailSheet extends StatelessWidget {
  const ChangeEmailSheet({super.key, required this.controller});

  final AccountController controller;

  static Future<void> show(AccountController controller) {
    return Get.bottomSheet<void>(
      ChangeEmailSheet(controller: controller),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.overlayScrim,
    ).whenComplete(controller.stopResendTimer);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.bgSurface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
            ),
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Change Email Address',
                          style: AppTextStyles.displayH4.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () => Get.back<void>(),
                        borderRadius: BorderRadius.circular(18),
                        child: const Padding(
                          padding: EdgeInsets.all(4),
                          child: CustomIcon(
                            AppIcons.closeX,
                            size: 22,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Obx(() {
                        final step = controller.emailStep.value;
                        return step == 0 ? _buildEmailStep() : _buildOtpStep();
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailStep() {
    final err = controller.emailError.value;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 22),
        _SheetField(
          label: 'First Name',
          hintText: 'Enter First name',
          controller: controller.confirmFirstNameCtrl,
        ),
        const SizedBox(height: 16),
        _SheetField(
          label: 'New email address',
          hintText: 'Enter Email',
          controller: controller.newEmailCtrl,
          keyboardType: TextInputType.emailAddress,
          errorText: err.isEmpty ? null : err,
        ),
        const SizedBox(height: 14),
        Text(
          'Your current email stays active until your new address is verified.',
          style: AppTextStyles.paragraphSmall.copyWith(
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 20),
        CustomButton(
          label: 'SAVE CHANGES',
          onPressed: controller.submitNewEmail,
        ),
      ],
    );
  }

  Widget _buildOtpStep() {
    final hasOtpErr = controller.emailOtpError.value;
    final secs = controller.resendSeconds.value.toString().padLeft(2, '0');
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text(
          'Enter the 6-digit code sent to your new email address.',
          style: AppTextStyles.paragraphSmall.copyWith(
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          controller.newEmailCtrl.text.trim(),
          style: AppTextStyles.paragraphSmallMedium.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Verification code',
          style: AppTextStyles.paragraphDefault.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        CustomOtpField(
          hasError: hasOtpErr,
          onChanged: (v) {
            controller.emailOtpCode.value = v;
            controller.emailOtpError.value = false;
          },
        ),
        if (hasOtpErr) ...[
          const SizedBox(height: 10),
          Text(
            'Incorrect code. Please check the code and try again.',
            style: AppTextStyles.paragraphSmall.copyWith(
              color: AppColors.stateError,
            ),
          ),
        ],
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: InkWell(
                onTap: controller.resendEmailCode,
                child: Text(
                  'Resend Code',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.paragraphSmall.copyWith(
                    color: controller.resendSeconds.value == 0
                        ? AppColors.brandPrimary
                        : AppColors.textMuted,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: RichText(
                textAlign: TextAlign.end,
                text: TextSpan(
                  style: AppTextStyles.paragraphSmall.copyWith(
                    color: AppColors.textMuted,
                  ),
                  children: [
                    const TextSpan(text: 'Available in '),
                    TextSpan(
                      text: '00:$secs',
                      style: AppTextStyles.paragraphSmall.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'For your security, this code expires after 10 minutes. Never share it with anyone.',
          style: AppTextStyles.paragraphSmall.copyWith(
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 20),
        CustomButton(
          label: 'VERIFY',
          onPressed: () {
            if (controller.verifyEmailOtp()) {
              Get.back<void>();
              Get.snackbar(
                'Email Updated',
                'Verified email ${controller.user.value.email}.',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: AppColors.textPrimary,
                colorText: AppColors.textOnBrand,
              );
            }
          },
        ),
      ],
    );
  }
}

class _SheetField extends StatelessWidget {
  const _SheetField({
    required this.label,
    required this.hintText,
    required this.controller,
    this.keyboardType,
    this.errorText,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: AppTextStyles.paragraphDefault.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: AppTextStyles.paragraphDefault.copyWith(
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            errorText: hasError ? errorText : null,
            hintStyle: AppTextStyles.paragraphDefault.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.textMuted,
            ),
            filled: true,
            fillColor: AppColors.bgSurface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 15,
            ),
            border: const OutlineInputBorder(
              borderRadius: AppRadius.input,
              borderSide: BorderSide(color: AppColors.borderSubtle),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppRadius.input,
              borderSide: BorderSide(
                color: hasError ? AppColors.stateError : AppColors.borderSubtle,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppRadius.input,
              borderSide: BorderSide(
                color: hasError ? AppColors.stateError : AppColors.textPrimary,
                width: 1.2,
              ),
            ),
            errorBorder: const OutlineInputBorder(
              borderRadius: AppRadius.input,
              borderSide: BorderSide(color: AppColors.stateError),
            ),
            focusedErrorBorder: const OutlineInputBorder(
              borderRadius: AppRadius.input,
              borderSide: BorderSide(color: AppColors.stateError, width: 1.2),
            ),
          ),
        ),
      ],
    );
  }
}
