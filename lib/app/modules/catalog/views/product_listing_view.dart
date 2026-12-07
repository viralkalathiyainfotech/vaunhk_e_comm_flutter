import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/components/product_card.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_states.dart';
import '../controllers/catalog_controller.dart';
import '../widgets/sort_by_sheet.dart';

/// Product Listing Page matching Figma `4208:45785` pixel-for-pixel.
class ProductListingView extends GetView<CatalogController> {
  const ProductListingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Obx(
          () => CustomAppBar(
            title: controller.pageTitle.value,
            showBottomBorder: false,
          ),
        ),
      ),
      body: ResponsiveContainer(
        child: Column(
          children: [
            _buildActiveFilterChips(),
            Expanded(
              child: Obx(() {
                final items = controller.products;
                if (items.isEmpty) {
                  return CustomEmptyState(
                    title: 'No Artifacts Match',
                    description:
                        'Adjust or clear your active filters to view available VAUNHK editions.',
                    iconAsset: AppIcons.filterSlidersLg,
                    actionLabel: 'Reset Filters',
                    onAction: controller.clearAllFilters,
                  );
                }

                final single = controller.isSingleColumn.value;
                final cols = AppResponsive.gridColumns(
                  context,
                  singleColumn: single,
                );

                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: items.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 14,
                    childAspectRatio: single
                        ? 0.68
                        : (AppResponsive.isSmallMobile(context) ? 0.52 : 0.56),
                  ),
                  itemBuilder: (context, index) {
                    final product = items[index];
                    return ProductCard(
                      product: product,
                      isWideEditorial: single,
                      imageHeight: single ? 320 : 215,
                      onTap: () => Get.toNamed<void>(
                        Routes.productDetail,
                        arguments: product.id,
                      )?.then((_) => controller.applyFiltersAndSort()),
                      onToggleWishlist: () =>
                          controller.toggleWishlist(product.id),
                    );
                  },
                );
              }),
            ),
            _buildBottomControlBar(context),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveFilterChips() {
    return Obx(() {
      final f = controller.filters.value;
      if (f.isEmpty) return const SizedBox.shrink();

      final chips = <Widget>[];
      if (f.genderFilter != null && f.genderFilter!.isNotEmpty) {
        chips.add(_chip(f.genderFilter!, controller.clearGenderFilter));
      }
      for (final val in f.selectedSartorialLines) {
        chips.add(_chip(val, () => controller.toggleFilterOption('sartorial_line', val)));
      }
      for (final val in f.selectedCategories) {
        chips.add(_chip(val, () => controller.toggleFilterOption('category', val)));
      }
      for (final val in f.selectedSizes) {
        chips.add(_chip('Size $val', () => controller.toggleFilterOption('size', val)));
      }
      for (final val in f.selectedCapsules) {
        chips.add(_chip(val, () => controller.toggleFilterOption('capsule', val)));
      }
      for (final val in f.selectedTextiles) {
        chips.add(_chip(val, () => controller.toggleFilterOption('textile', val)));
      }
      for (final val in f.selectedColors) {
        chips.add(_chip(val, () => controller.toggleFilterOption('palette', val)));
      }
      for (final val in f.selectedAllocationStatuses) {
        chips.add(_chip(val, () => controller.toggleFilterOption('allocation', val)));
      }

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: const BoxDecoration(
          color: AppColors.bgSurface,
          border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ...chips,
              TextButton(
                onPressed: controller.clearAllFilters,
                child: Text(
                  'Clear all',
                  style: AppTextStyles.paragraphMicroBold.copyWith(
                    color: AppColors.brandPrimary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _chip(String label, VoidCallback onRemove) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.bgElevated,
        borderRadius: AppRadius.chip,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: AppTextStyles.paragraphMicroMedium),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: onRemove,
            child: const CustomIcon(AppIcons.closeMuted, size: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomControlBar(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Container(
      decoration: BoxDecoration(
        color: surface,
        border: const Border(top: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: AppDimensions.filterBarHeight,
          child: Obx(() {
            final count = controller.filters.value.activeCount;
            final single = controller.isSingleColumn.value;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: InkWell(
                          onTap: () => Get.toNamed<void>(Routes.filter),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CustomIcon(
                                  AppIcons.filterSliders,
                                  size: 16,
                                  color: onSurface,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  count > 0 ? 'FILTER ($count)' : 'FILTER',
                                  style: AppTextStyles.uiButtonSm.copyWith(
                                    color: onSurface,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      if (single) controller.toggleGridMode();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: CustomIcon(
                        AppIcons.gridTwoCol,
                        size: 22,
                        color: !single ? onSurface : AppColors.textMuted,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  InkWell(
                    onTap: () {
                      if (!single) controller.toggleGridMode();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: CustomIcon(
                        AppIcons.gridFourBox,
                        size: 22,
                        color: single ? onSurface : AppColors.textMuted,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: InkWell(
                          onTap: () => SortBySheet.show(controller),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'SORT BY',
                                  style: AppTextStyles.uiButtonSm.copyWith(
                                    color: onSurface,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                CustomIcon(
                                  AppIcons.chevronUp,
                                  size: 16,
                                  color: onSurface,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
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
