import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../data/models/filter_options_model.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../controllers/catalog_controller.dart';

/// Sort By bottom sheet matching Figma `Short By` UI (`media_1796702561951_5c453968`).
class SortBySheet extends StatelessWidget {
  const SortBySheet({super.key, required this.controller});

  final CatalogController controller;

  static Future<void> show(CatalogController controller) {
    return Get.bottomSheet<void>(
      SortBySheet(controller: controller),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.overlayScrim,
    );
  }

  @override
  Widget build(BuildContext context) {
    final maxH = MediaQuery.sizeOf(context).height * 0.85;
    return Align(
      alignment: Alignment.bottomCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 640, maxHeight: maxH),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 136,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.bgSurface,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 10),
            Flexible(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.bgSurface,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 16, 10),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Short By',
                                style: AppTextStyles.headingMd.copyWith(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () => Get.back<void>(),
                              borderRadius: BorderRadius.circular(20),
                              child: const Padding(
                                padding: EdgeInsets.all(6),
                                child: CustomIcon(
                                  AppIcons.closeX,
                                  size: 20,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Flexible(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.only(top: 4, bottom: 20),
                          child: Obx(() {
                            final current = controller.sortOption.value;
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: SortOption.values.map((opt) {
                                final selected = opt == current;
                                return InkWell(
                                  onTap: () {
                                    controller.setSortOption(opt);
                                    Get.back<void>();
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 14,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            opt.label.toUpperCase(),
                                            style: AppTextStyles.paragraphSmall
                                                .copyWith(
                                              fontWeight: selected
                                                  ? FontWeight.w500
                                                  : FontWeight.w400,
                                              color: selected
                                                  ? AppColors.textPrimary
                                                  : AppColors.textSecondary,
                                            ),
                                          ),
                                        ),
                                        if (selected)
                                          const CustomIcon(
                                            AppIcons.checkBrand,
                                            size: 18,
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
