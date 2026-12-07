import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../controllers/account_controller.dart';

/// Edit Profile screen matching Figma `My Account~Edit` (`3762:42767`).
class EditAccountView extends GetView<AccountController> {
  const EditAccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Edit Profile'),
      body: ResponsiveContainer(
        maxWidth: 520,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                label: 'FIRST NAME',
                controller: controller.firstNameCtrl,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'LAST NAME',
                controller: controller.lastNameCtrl,
              ),
              const SizedBox(height: 16),
              Obx(
                () => CustomTextField(
                  label: 'EMAIL ADDRESS',
                  readOnly: true,
                  controller: TextEditingController(
                    text: controller.user.value.email,
                  ),
                  suffix: TextButton(
                    onPressed: () {
                      controller.resetEmailFlow();
                      Get.toNamed<void>(Routes.changeEmail);
                    },
                    child: Text(
                      'Change',
                      style: AppTextStyles.paragraphMicroBold.copyWith(
                        color: AppColors.brandPrimary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'MOBILE NUMBER',
                controller: controller.phoneCtrl,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'CITY / REGION',
                controller: controller.locationCtrl,
              ),
              const SizedBox(height: 28),
              CustomButton(
                label: 'Save Changes',
                onPressed: controller.saveProfileChanges,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
