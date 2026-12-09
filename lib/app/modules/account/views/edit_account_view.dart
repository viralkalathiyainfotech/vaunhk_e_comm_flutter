import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../controllers/account_controller.dart';
import '../widgets/change_email_sheet.dart';
import '../widgets/profile_photo_sheet.dart';

/// Edit Profile screen matching Figma `My Account~Edit` (`3762:42767` / `media_1796789397457_1a39671f`) pixel-for-pixel.
class EditAccountView extends GetView<AccountController> {
  const EditAccountView({super.key});

  Future<void> _showGenderPicker(BuildContext context) async {
    const options = ['Woman', 'Man', 'Non-binary', 'Prefer not to say'];
    await Get.bottomSheet<void>(
      Container(
        decoration: const BoxDecoration(
          color: AppColors.bgSurface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        ),
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Select Gender',
                      style: AppTextStyles.displayH4.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => Get.back<void>(),
                    child: const Padding(
                      padding: EdgeInsets.all(4),
                      child: CustomIcon(
                        AppIcons.closeX,
                        size: 20,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ...options.map((g) {
                final selected = controller.selectedGender.value == g;
                return InkWell(
                  onTap: () {
                    controller.selectedGender.value = g;
                    Get.back<void>();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            g,
                            style: AppTextStyles.paragraphDefault.copyWith(
                              color: selected
                                  ? AppColors.brandPrimary
                                  : AppColors.textPrimary,
                              fontWeight: selected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                        if (selected)
                          const CustomIcon(AppIcons.checkBrand, size: 18),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.overlayScrim,
    );
  }

  Future<void> _pickDateOfBirth(BuildContext context) async {
    final now = DateTime.now();
    final initial = DateTime(now.year - 26, 6, 15);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1920),
      lastDate: DateTime(now.year - 13, now.month, now.day),
    );
    if (picked != null) {
      final y = picked.year.toString();
      final m = picked.month.toString().padLeft(2, '0');
      final d = picked.day.toString().padLeft(2, '0');
      controller.selectedDob.value = '$y-$m-$d';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: const CustomAppBar(
        title: 'My Account',
        backgroundColor: AppColors.bgCanvas,
      ),
      body: ResponsiveContainer(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() {
                      final user = controller.user.value;
                      return Container(
                        width: double.infinity,
                        color: AppColors.bgCanvas,
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            ProfileAvatar(
                              user: user,
                              size: 74,
                              showUploadIcon: true,
                              isUploading: controller.isUploadingPhoto.value,
                              onTap: () => ProfilePhotoSheet.show(controller),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user.fullName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.headingMd.copyWith(
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Your Vaunhk account',
                                    style: AppTextStyles.paragraphSmall
                                        .copyWith(color: AppColors.textMuted),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _AccountField(
                            label: 'First Name',
                            hintText: 'Enter First name',
                            controller: controller.firstNameCtrl,
                          ),
                          const SizedBox(height: 16),
                          _AccountField(
                            label: 'Last Name',
                            hintText: 'Enter last name',
                            controller: controller.lastNameCtrl,
                          ),
                          const SizedBox(height: 16),
                          _AccountField(
                            label: 'Phone Number',
                            hintText: 'Enter Phone number',
                            controller: controller.phoneCtrl,
                            keyboardType: TextInputType.phone,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  'Email Address',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.paragraphDefault.copyWith(
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerRight,
                                  child: InkWell(
                                    onTap: () {
                                      controller.resetEmailFlow();
                                      ChangeEmailSheet.show(controller);
                                    },
                                    child: Text(
                                      'Change email address',
                                      style: AppTextStyles.paragraphDefault
                                          .copyWith(
                                        color: AppColors.textMuted,
                                        decoration: TextDecoration.underline,
                                        decorationColor: AppColors.textMuted,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Obx(() {
                            final email = controller.user.value.email;
                            return InkWell(
                              borderRadius: AppRadius.input,
                              onTap: () {
                                controller.resetEmailFlow();
                                ChangeEmailSheet.show(controller);
                              },
                              child: Container(
                                width: double.infinity,
                                height: 56,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                alignment: Alignment.centerLeft,
                                decoration: BoxDecoration(
                                  color: AppColors.bgSurface,
                                  borderRadius: AppRadius.input,
                                  border: Border.all(
                                    color: AppColors.borderSubtle,
                                  ),
                                ),
                                child: Text(
                                  email.isNotEmpty
                                      ? email
                                      : 'Enter email address',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.paragraphSmall.copyWith(
                                    color: email.isNotEmpty
                                        ? AppColors.textPrimary
                                        : AppColors.textMuted,
                                  ),
                                ),
                              ),
                            );
                          }),
                          const SizedBox(height: 16),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Obx(() {
                                  final gender =
                                      controller.selectedGender.value;
                                  return _SelectorField(
                                    label: 'Gender',
                                    placeholder: 'Select gender',
                                    value: gender,
                                    onTap: () => _showGenderPicker(context),
                                  );
                                }),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Obx(() {
                                  final dob = controller.selectedDob.value;
                                  return _SelectorField(
                                    label: 'Date of Birth',
                                    placeholder: 'Select date',
                                    value: dob,
                                    onTap: () => _pickDateOfBirth(context),
                                  );
                                }),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: CustomButton(
                  label: 'SAVE CHANGES',
                  onPressed: controller.saveProfileChanges,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountField extends StatelessWidget {
  const _AccountField({
    required this.label,
    required this.hintText,
    required this.controller,
    this.keyboardType,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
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
            enabledBorder: const OutlineInputBorder(
              borderRadius: AppRadius.input,
              borderSide: BorderSide(color: AppColors.borderSubtle),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: AppRadius.input,
              borderSide: BorderSide(color: AppColors.textPrimary, width: 1.2),
            ),
          ),
        ),
      ],
    );
  }
}

class _SelectorField extends StatelessWidget {
  const _SelectorField({
    required this.label,
    required this.placeholder,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String placeholder;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasValue = value.isNotEmpty;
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
        InkWell(
          borderRadius: AppRadius.input,
          onTap: onTap,
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: AppColors.bgSurface,
              borderRadius: AppRadius.input,
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    hasValue ? value : placeholder,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.paragraphDefault.copyWith(
                      fontWeight: FontWeight.w500,
                      color: hasValue
                          ? AppColors.textPrimary
                          : AppColors.textMuted,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                const CustomIcon(
                  AppIcons.closeMuted,
                  size: 20,
                  color: AppColors.textMuted,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
