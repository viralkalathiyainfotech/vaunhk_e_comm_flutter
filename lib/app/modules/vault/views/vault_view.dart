import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_image.dart';
import '../../main_shell/controllers/main_shell_controller.dart';
import '../controllers/vault_controller.dart';

/// Vault category index matching Figma `Vault` (`3842:43337`) pixel-for-pixel.
class VaultView extends GetView<VaultController> {
  const VaultView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      body: SafeArea(
        bottom: false,
        child: ResponsiveContainer(
          child: Column(
            children: [
              InkWell(
                onTap: () => Get.find<MainShellController>().switchTab(2),
                child: Container(
                  height: 56,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: const BoxDecoration(
                    color: AppColors.bgSurface,
                    border: Border(
                      bottom: BorderSide(color: AppColors.borderSubtle),
                    ),
                  ),
                  child: Row(
                    children: [
                      const CustomIcon(
                        AppIcons.search,
                        size: 22,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Search the store',
                        style: AppTextStyles.paragraphDefault.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Obx(() {
                  final cats = controller.categories;
                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: cats.length,
                    itemBuilder: (context, index) {
                      final cat = cats[index];
                      return GestureDetector(
                        onTap: () {
                          if (cat.id == 'lookbook') {
                            Get.toNamed<void>(Routes.lookbook);
                          } else {
                            Get.toNamed<void>(
                              Routes.vaultCategory,
                              arguments: {'key': cat.id, 'title': cat.title},
                            );
                          }
                        },
                        child: SizedBox(
                          height: AppResponsive.isSmallMobile(context)
                              ? 290
                              : (AppResponsive.isTablet(context) ||
                                      AppResponsive.isDesktop(context)
                                  ? 360
                                  : 320),
                          width: double.infinity,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              CustomImage(
                                cat.imageAsset,
                                fit: BoxFit.cover,
                                alignment: const Alignment(0, -0.55),
                              ),
                              const DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    stops: [0.35, 1.0],
                                    colors: [
                                      Color(0x00000000),
                                      Color(0x99000000),
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 18),
                                child: Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Text(
                                    cat.title,
                                    style: AppTextStyles.paragraphNav.copyWith(
                                      color: AppColors.textOnBrand,
                                      fontWeight: FontWeight.w500,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.textOnBrand,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
