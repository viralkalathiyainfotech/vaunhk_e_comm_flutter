import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../controllers/catalog_controller.dart';

/// Full-screen Filter page matching Figma `4004:53605` (`steps/87/media_0.png` & `steps/93/media_0.png`) pixel-for-pixel.
class FilterView extends GetView<CatalogController> {
  const FilterView({super.key});

  @override
  Widget build(BuildContext context) {
    final groups = controller.filterGroups;

    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      body: SafeArea(
        child: ResponsiveContainer(
          maxWidth: 640,
          child: Column(
            children: [
              Container(
                height: 56,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: const BoxDecoration(
                  color: AppColors.bgSurface,
                  border: Border(
                    bottom: BorderSide(color: AppColors.borderSubtle),
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      'FILTER',
                      style: AppTextStyles.paragraphDefault.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: () => Get.back<void>(),
                      borderRadius: BorderRadius.circular(18),
                      child: const Padding(
                        padding: EdgeInsets.all(6),
                        child: CustomIcon(
                          AppIcons.closeMuted,
                          size: 20,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: groups.length,
                  itemBuilder: (context, idx) {
                    final group = groups[idx];
                    return Obx(() {
                      final expanded =
                          controller.expandedGroups[group.id] ?? false;
                      return Container(
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: AppColors.borderSubtle),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: () =>
                                  controller.toggleGroupExpanded(group.id),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 20),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        group.title,
                                        style: AppTextStyles.paragraphSmallBold
                                            .copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                    ),
                                    CustomIcon(
                                      expanded
                                          ? AppIcons.minusMuted
                                          : AppIcons.plusMuted,
                                      size: 18,
                                      color: AppColors.textMuted,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (expanded)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: group.options.map((opt) {
                                    final selected = controller.isOptionSelected(
                                      group.id,
                                      opt.label,
                                    );
                                    return InkWell(
                                      onTap: () => controller.toggleFilterOption(
                                        group.id,
                                        opt.label,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 9,
                                        ),
                                        child: Row(
                                          children: [
                                            if (opt.swatchColor != null) ...[
                                              Container(
                                                width: 14,
                                                height: 14,
                                                decoration: BoxDecoration(
                                                  color: opt.swatchColor,
                                                  borderRadius:
                                                      BorderRadius.circular(2),
                                                  border: Border.all(
                                                    color: AppColors.borderMedium,
                                                    width: 0.7,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                            ],
                                            Flexible(
                                              child: RichText(
                                                text: TextSpan(
                                                  style: AppTextStyles
                                                      .paragraphSmall
                                                      .copyWith(
                                                    color: selected
                                                        ? AppColors.brandPrimary
                                                        : AppColors.textPrimary,
                                                    fontWeight: selected
                                                        ? FontWeight.w600
                                                        : FontWeight.w400,
                                                  ),
                                                  children: [
                                                    TextSpan(text: opt.label),
                                                    const TextSpan(text: '  '),
                                                    TextSpan(
                                                      text: '[${opt.count}]',
                                                      style: AppTextStyles
                                                          .paragraphMicro
                                                          .copyWith(
                                                        fontStyle:
                                                            FontStyle.italic,
                                                        color:
                                                            AppColors.textMuted,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            if (selected) ...[
                                              const SizedBox(width: 8),
                                              const CustomIcon(
                                                AppIcons.checkBrand,
                                                size: 16,
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                          ],
                        ),
                      );
                    });
                  },
                ),
              ),
              Obx(() {
                final activeCount = controller.filters.value.activeCount;
                final resultCount = controller.products.length;
                if (activeCount == 0) return const SizedBox.shrink();
                return Container(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                  decoration: const BoxDecoration(
                    color: AppColors.bgSurface,
                    border: Border(
                      top: BorderSide(color: AppColors.borderSubtle),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          label: 'CLEAR ($activeCount)',
                          variant: CustomButtonVariant.outline,
                          size: CustomButtonSize.md,
                          onPressed: controller.clearAllFilters,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: CustomButton(
                          label: 'VIEW $resultCount ARTIFACTS',
                          size: CustomButtonSize.md,
                          onPressed: () => Get.back<void>(),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
