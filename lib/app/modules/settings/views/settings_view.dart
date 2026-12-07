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
import '../../../shared/widgets/custom_controls.dart';
import '../../../shared/widgets/custom_dialog.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../controllers/settings_controller.dart';

/// Settings screen matching Figma `Settings ~ Main` (`3956:53707`, `steps/118/media_0.png`) pixel-for-pixel.
class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: const CustomAppBar(
        title: 'Settings',
        showBack: true,
      ),
      body: ResponsiveContainer(
        child: Obx(() {
          final user = controller.user.value;
          return SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionHeading('NOTIFICATIONS'),
                _toggleRow(
                  'Order Updates',
                  user.orderUpdates,
                  controller.toggleOrderUpdates,
                  onSurface,
                ),
                _toggleRow(
                  'Delivery Updates',
                  user.pushNotifications,
                  controller.togglePushNotifications,
                  onSurface,
                ),
                _toggleRow(
                  'Payment Alerts',
                  user.editorialDrops,
                  controller.toggleEditorialDrops,
                  onSurface,
                ),
                _toggleRow(
                  'Account Activity',
                  user.biometricAuth,
                  controller.toggleBiometricAuth,
                  onSurface,
                ),
                _sectionHeading('ACCOUNT'),
                _navRow(
                  'My Account (${user.fullName})',
                  () => Get.toNamed<void>(Routes.myAccount),
                  onSurface,
                ),
                _navRow(
                  'My Orders',
                  () => Get.toNamed<void>(Routes.orders),
                  onSurface,
                ),
                _sectionHeading('SUPPORT'),
                _navRow(
                  'Contact Us',
                  () => _showContactDialog(context),
                  onSurface,
                ),
                _sectionHeading('PAYMENTS'),
                _navRow(
                  'Manage Payment',
                  () => Get.toNamed<void>(Routes.payments),
                  onSurface,
                ),
                _sectionHeading('DEVICE & LOGIN INFO'),
                _navRow(
                  'Login Activity',
                  () => _showLoginActivityDialog(context),
                  onSurface,
                ),
                const SizedBox(height: 12),
                Container(
                  color: AppColors.bgSurface,
                  child: InkWell(
                    onTap: _showLogoutSheet,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 18,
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
                              style: AppTextStyles.paragraphDefaultBold
                                  .copyWith(color: AppColors.stateError),
                            ),
                          ),
                          const CustomIcon(
                            AppIcons.chevronRight,
                            size: 18,
                            color: AppColors.stateError,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _sectionHeading(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
      child: Text(
        title,
        style: AppTextStyles.paragraphMicroMedium.copyWith(
          color: AppColors.textMuted,
          letterSpacing: 0.4,
        ),
      ),
    );
  }

  Widget _navRow(String title, VoidCallback onTap, Color onSurface) {
    return Container(
      color: AppColors.bgSurface,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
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
                    color: onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const CustomIcon(
                AppIcons.chevronRight,
                size: 18,
                color: AppColors.textPrimary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _toggleRow(
    String title,
    bool value,
    ValueChanged<bool> onChanged,
    Color onSurface,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: const BoxDecoration(
        color: AppColors.bgSurface,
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
                color: onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          CustomSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }

  void _showLogoutSheet() {
    CustomBottomSheet.show<void>(
      title: 'Log Out?',
      subtitle:
          'You will need to verify via SMS or email OTP the next time you access VAUNHK.',
      child: Column(
        children: [
          CustomButton(
            label: 'Log Out',
            variant: CustomButtonVariant.danger,
            onPressed: () {
              Get.back<void>();
              controller.logout();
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

  void _showLoginActivityDialog(BuildContext context) {
    CustomDialog.show(
      title: 'Login Activity',
      message: 'Recent authenticated client sessions:',
      confirmLabel: 'Done',
      cancelLabel: 'Close',
      extraContent: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            '• iPhone 16 Pro · Toronto, CA (Active Now)',
            style: AppTextStyles.paragraphSmallMedium,
          ),
          SizedBox(height: 6),
          Text(
            '• MacBook Pro Safari · Toronto, CA (Apr 4, 2026)',
            style: AppTextStyles.paragraphMicro,
          ),
        ],
      ),
    );
  }

  void _showContactDialog(BuildContext context) {
    CustomDialog.show(
      title: 'VAUNHK Client Concierge',
      message:
          'Dedicated styling & allocation specialists available Monday–Saturday, 9:00 AM – 7:00 PM EST.',
      confirmLabel: 'OK',
      cancelLabel: 'Dismiss',
      extraContent: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Email: atelier@vaunhk.com',
            style: AppTextStyles.paragraphSmallBold,
          ),
          SizedBox(height: 4),
          Text(
            'Phone: +1 (416) 555-0100',
            style: AppTextStyles.paragraphSmall,
          ),
        ],
      ),
    );
  }
}
