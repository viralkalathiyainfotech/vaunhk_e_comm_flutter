import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

/// OTP Verification screen matching Figma `3617:100155` pixel-for-pixel.
class OtpView extends StatefulWidget {
  const OtpView({super.key});

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  final List<TextEditingController> _digitControllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  AuthController get controller => Get.find<AuthController>();

  @override
  void dispose() {
    for (final c in _digitControllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _emit() {
    controller.onOtpChanged(_digitControllers.map((c) => c.text).join());
  }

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
              final hasError = controller.otpError.value;
              final secs = controller.resendSeconds.value;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () => Get.back<void>(),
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
                            'Verify Your\nNumber',
                            style: AppTextStyles.displayH2.copyWith(
                              fontSize: AppResponsive.isSmallMobile(context)
                                  ? 38
                                  : 46,
                              height: 50 / 48,
                              fontWeight: FontWeight.w700,
                              color: onSurface,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'Verification code',
                            style: AppTextStyles.paragraphDefault.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 14),
                          LayoutBuilder(
                            builder: (context, boxConstraints) {
                              const gap = 8.0;
                              final raw =
                                  (boxConstraints.maxWidth - gap * 5) / 6;
                              final boxSize = raw.clamp(40.0, 61.0);
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: List.generate(6, (index) {
                                  return SizedBox(
                                    width: boxSize,
                                    height: boxSize,
                                    child: TextField(
                                      controller: _digitControllers[index],
                                      focusNode: _focusNodes[index],
                                      keyboardType: TextInputType.number,
                                      textAlign: TextAlign.center,
                                      maxLength: 1,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                      ],
                                      style: AppTextStyles.paragraphLead
                                          .copyWith(
                                        color: hasError
                                            ? AppColors.stateError
                                            : onSurface,
                                      ),
                                      onChanged: (v) {
                                        if (v.isNotEmpty && index < 5) {
                                          _focusNodes[index + 1].requestFocus();
                                        } else if (v.isEmpty && index > 0) {
                                          _focusNodes[index - 1].requestFocus();
                                        }
                                        _emit();
                                      },
                                      decoration: InputDecoration(
                                        counterText: '',
                                        hintText: '0',
                                        hintStyle: AppTextStyles.paragraphLead
                                            .copyWith(
                                          color: AppColors.textSecondary,
                                        ),
                                        contentPadding: EdgeInsets.zero,
                                        filled: true,
                                        fillColor: hasError
                                            ? AppColors.stateErrorSurface
                                            : AppColors.bgCanvas,
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: AppRadius.input,
                                          borderSide: BorderSide(
                                            color: hasError
                                                ? AppColors.stateError
                                                : AppColors.borderSubtle,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: AppRadius.input,
                                          borderSide: BorderSide(
                                            color: hasError
                                                ? AppColors.stateError
                                                : AppColors.textPrimary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              );
                            },
                          ),
                          if (hasError &&
                              controller.otpErrorMessage.value.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              controller.otpErrorMessage.value,
                              style: AppTextStyles.paragraphMicro.copyWith(
                                color: AppColors.stateError,
                              ),
                            ),
                          ],
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: GestureDetector(
                                  onTap: secs == 0 ? controller.resendOtp : null,
                                  child: Text(
                                    'Resend Code',
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.paragraphSmallMedium
                                        .copyWith(
                                      color: secs == 0
                                          ? AppColors.brandPrimary
                                          : AppColors.textMuted,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: RichText(
                                  overflow: TextOverflow.ellipsis,
                                  text: TextSpan(
                                    style: AppTextStyles.paragraphSmallMedium
                                        .copyWith(color: AppColors.textMuted),
                                    children: [
                                      const TextSpan(text: 'Available in '),
                                      TextSpan(
                                        text: controller.formattedTimer,
                                        style: AppTextStyles
                                            .paragraphSmallMedium
                                            .copyWith(
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 56,
                    child: CustomButton(
                      label: 'VERIFY',
                      onPressed: controller.verifyOtp,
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
