import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_bottom_sheet.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../controllers/account_controller.dart';
import '../widgets/profile_photo_sheet.dart';

/// My Account screen matching Figma `3762:41696` (`steps/111/media_0.png`) pixel-for-pixel.
class MyAccountView extends GetView<AccountController> {
  const MyAccountView({super.key, this.showBack = true});

  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: CustomAppBar(
        title: 'Profile',
        showBack: showBack,
        backgroundColor: AppColors.bgCanvas,
      ),
      body: ResponsiveContainer(
        child: Obx(() {
          final user = controller.user.value;
          return SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  color: AppColors.bgCanvas,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      ProfileAvatar(
                        user: user,
                        size: 74,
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
                              style: AppTextStyles.headingMd
                                  .copyWith(color: onSurface),
                            ),
                            Text(
                              'Your Vaunhk account',
                              style: AppTextStyles.paragraphSmall
                                  .copyWith(color: AppColors.textMuted),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Get.toNamed<void>(Routes.editAccount),
                        icon: const CustomIcon(AppIcons.editPen, size: 20),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionHeading('PERSONAL INFORMATION'),
                      _menuItem(
                        title: 'Personal Details',
                        onTap: () => Get.toNamed<void>(Routes.editAccount),
                      ),
                      _menuItem(
                        title: 'Address',
                        onTap: () => Get.toNamed<void>(Routes.addresses),
                      ),
                      _menuItem(
                        title: 'Payment Methods',
                        onTap: () => Get.toNamed<void>(Routes.payments),
                      ),
                      _sectionHeading('MY ACTIVITY'),
                      _menuItem(
                        title: 'My Orders',
                        onTap: () => Get.toNamed<void>(Routes.orders),
                      ),
                      _menuItem(
                        title: 'My Wishlist',
                        onTap: () => Get.toNamed<void>(Routes.wishlist),
                      ),
                      _sectionHeading('SETTINGS'),
                      _menuItem(
                        title: 'Settings',
                        onTap: () => Get.toNamed<void>(Routes.settings),
                      ),
                      _sectionHeading('ACCOUNT & SUPPORT'),
                      _menuItem(
                        title: 'CONTACT US',
                        onTap: () => Get.toNamed<void>(Routes.faq),
                      ),
                      _menuItem(
                        title: 'FAQ',
                        onTap: () => Get.toNamed<void>(Routes.faq),
                      ),
                      _menuItem(
                        title: 'Privacy Policy',
                        onTap: () => Get.toNamed<void>(
                          Routes.legal,
                          arguments: 'Privacy Policy',
                        ),
                      ),
                      _menuItem(
                        title: 'Terms & Conditions',
                        onTap: () => Get.toNamed<void>(
                          Routes.legal,
                          arguments: 'Terms & Conditions',
                        ),
                      ),
                      InkWell(
                        onTap: _showSignOutSheet,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 20,
                          ),
                          decoration: const BoxDecoration(
                            border: Border(
                              top: BorderSide(color: AppColors.borderSubtle),
                              bottom: BorderSide(color: AppColors.borderSubtle),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Sign Out',
                                  style: AppTextStyles.paragraphDefault.copyWith(
                                    color: AppColors.stateError,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const CustomIcon(
                                AppIcons.chevronRight,
                                size: 20,
                                color: AppColors.stateError,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _sectionHeading(String text) {
    return Container(
      width: double.infinity,
      color: AppColors.bgSurface,
      padding: const EdgeInsets.fromLTRB(0, 18, 0, 12),
      child: Text(
        text,
        style: AppTextStyles.paragraphSmallMedium.copyWith(
          color: AppColors.textMuted,
          letterSpacing: 0.4,
        ),
      ),
    );
  }

  Widget _menuItem({
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.borderSubtle),
            bottom: BorderSide(color: AppColors.borderSubtle),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.paragraphDefault.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const CustomIcon(
              AppIcons.chevronRight,
              size: 20,
              color: AppColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }

  void _showSignOutSheet() {
    CustomBottomSheet.show<void>(
      title: 'Log Out?',
      subtitle: 'You can sign back in anytime using your mobile number or email.',
      child: Column(
        children: [
          CustomButton(
            label: 'Log Out',
            variant: CustomButtonVariant.danger,
            onPressed: () {
              Get.back<void>();
              Get.offAllNamed<void>(Routes.signIn);
            },
          ),
          const SizedBox(height: 10),
          CustomButton(
            label: 'Stay Signed In',
            variant: CustomButtonVariant.outline,
            onPressed: () => Get.back<void>(),
          ),
        ],
      ),
    );
  }
}
