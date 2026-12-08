import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_shadows.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/components/product_card.dart';
import '../../../shared/components/section_title.dart';
import '../../../shared/components/status_badge.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_image.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../home/controllers/home_controller.dart';
import '../../main_shell/controllers/main_shell_controller.dart';
import '../controllers/product_detail_controller.dart';

/// Product Detail Page matching Figma `4037:9883` pixel-for-pixel.
class ProductDetailView extends GetView<ProductDetailController> {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final cartCtrl = Get.find<CartController>();

    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: CustomAppBar(
        title: '',
        showBottomBorder: false,
        actions: [
          Obx(() {
            final bagCount = cartCtrl.totalItemCount;
            return InkWell(
              onTap: () {
                if (Get.isRegistered<MainShellController>()) {
                  Get.back<void>();
                  Get.find<MainShellController>().switchTab(3);
                } else {
                  Get.toNamed<void>(Routes.orderSummary);
                }
              },
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const CustomIcon(
                    AppIcons.navCart,
                    size: 24,
                    color: AppColors.brandPrimary,
                  ),
                  if (bagCount > 0)
                    Positioned(
                      right: -4,
                      top: -2,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 1,
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.brandPrimary,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '$bagCount',
                          style: AppTextStyles.uiBadge.copyWith(fontSize: 9),
                        ),
                      ),
                    ),
                ],
              ),
            );
          }),
        ],
      ),
      body: ResponsiveContainer(
        child: Obx(() {
          final item = controller.product.value;
          final badges = item.effectiveBadges;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImageGallery(item.images, badges, item.isWishlisted),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.collection,
                        style: AppTextStyles.paragraphSmallMedium.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.title,
                        style: AppTextStyles.headingMd.copyWith(
                          fontWeight: FontWeight.w500,
                          color: onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        CurrencyFormatter.formatCad(item.priceCad),
                        style: AppTextStyles.paragraphDefaultBold.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Divider(height: 1),
                      const SizedBox(height: 16),
                      Center(
                        child: Text(
                          controller.selectedColorName,
                          style: AppTextStyles.paragraphSmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(item.colorVariants.length, (i) {
                          final variant = item.colorVariants[i];
                          final selected = controller.selectedColorIndex.value == i;
                          return GestureDetector(
                            onTap: variant.inStock
                                ? () => controller.selectColor(i)
                                : null,
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 6),
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: selected
                                      ? AppColors.textPrimary
                                      : Colors.transparent,
                                  width: 1.5,
                                ),
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: variant.color.withValues(
                                        alpha: variant.inStock ? 1.0 : 0.45,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  if (!variant.inStock)
                                    Transform.rotate(
                                      angle: -0.78,
                                      child: Container(
                                        width: 24,
                                        height: 1.5,
                                        color: AppColors.bgSurface,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 16),
                      const Divider(height: 1),
                      const SizedBox(height: 14),
                      Center(
                        child: Text(
                          item.isAvailable
                              ? 'Low Stock (Only 2 units remaining)'
                              : 'Allocation Exhausted',
                          style: AppTextStyles.paragraphSmall.copyWith(
                            color: item.isAvailable
                                ? AppColors.stateWarning
                                : AppColors.stateError,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: item.sizes.map((size) {
                          final disabled = item.unavailableSizes.contains(size);
                          final selected = controller.selectedSize.value == size;
                          return GestureDetector(
                            onTap: disabled
                                ? null
                                : () => controller.selectSize(size),
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 10),
                              padding: const EdgeInsets.only(bottom: 2),
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: selected
                                        ? AppColors.brandPrimary
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                              ),
                              child: Text(
                                size,
                                style: AppTextStyles.paragraphDefaultBold.copyWith(
                                  color: disabled
                                      ? AppColors.borderMedium
                                      : onSurface,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                      RichText(
                        text: TextSpan(
                          style: AppTextStyles.paragraphMicro.copyWith(
                            color: AppColors.textSecondary,
                          ),
                          children: [
                            TextSpan(
                              text: 'FIT : ',
                              style: AppTextStyles.paragraphMicroBold.copyWith(
                                color: onSurface,
                              ),
                            ),
                            TextSpan(text: item.fitNote),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Divider(height: 1),
                      _infoRow(
                        label: 'Description',
                        onTap: () => Get.toNamed<void>(
                          Routes.productDescription,
                          arguments: item,
                        ),
                      ),
                      _infoRow(
                        label: 'Size guide',
                        onTap: () => Get.toNamed<void>(
                          Routes.productSizeGuide,
                          arguments: controller.selectedSize.value,
                        ),
                      ),
                      _infoRow(
                        label: 'Shipping & Delivery',
                        onTap: () => Get.toNamed<void>(
                          Routes.productShipping,
                        ),
                      ),
                      _infoRow(
                        label: 'Product Care and Composition',
                        onTap: () => Get.toNamed<void>(
                          Routes.productCare,
                          arguments: item,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                const SectionTitle(
                  eyebrow: 'CURATED ESSENTIALS',
                  title: 'TRENDING ARTIFACTS',
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 306,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.trendingProducts.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 14),
                    itemBuilder: (context, idx) {
                      final rec = controller.trendingProducts[idx];
                      return SizedBox(
                        width: 182,
                        child: ProductCard(
                          product: rec,
                          imageHeight: 215,
                          onTap: () => controller.loadProduct(rec.id),
                          onToggleWishlist: () {
                            if (Get.isRegistered<HomeController>()) {
                              Get.find<HomeController>().toggleWishlist(rec.id);
                            }
                            controller.loadProduct(item.id);
                          },
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          );
        }),
      ),
      bottomNavigationBar: Obx(() {
        final available = controller.canPurchase;
        return Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: const BoxDecoration(
            color: AppColors.bgSurface,
            border: Border(top: BorderSide(color: AppColors.borderSubtle)),
            boxShadow: AppShadows.bottomBar,
          ),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'CHECKOUT',
                    variant: CustomButtonVariant.outline,
                    onPressed: available
                        ? () => controller.addToBag(checkoutImmediately: true)
                        : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    label: available ? 'ADD TO BAG' : 'UNAVAILABLE',
                    variant: CustomButtonVariant.primary,
                    onPressed: available
                        ? () => controller.addToBag(checkoutImmediately: false)
                        : null,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildImageGallery(
    List<String> images,
    List badges,
    bool wishlisted,
  ) {
    return Container(
      height: 410,
      width: double.infinity,
      color: const Color(0xFFE9EBEE),
      child: Stack(
        children: [
          PageView.builder(
            itemCount: images.length,
            onPageChanged: (i) => controller.currentImageIndex.value = i,
            itemBuilder: (context, idx) {
              return GestureDetector(
                onTap: () => Get.toNamed<void>(
                  Routes.productGallery,
                  arguments: {'images': images, 'initialIndex': idx},
                ),
                child: CustomImage(
                  images[idx],
                  width: double.infinity,
                  height: 410,
                  fit: BoxFit.cover,
                ),
              );
            },
          ),
          Positioned(
            left: 14,
            top: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: badges
                  .map(
                    (b) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: ProductTagBadge(badgeType: b),
                    ),
                  )
                  .toList(),
            ),
          ),
          Positioned(
            right: 14,
            bottom: 14,
            child: GestureDetector(
              onTap: controller.toggleWishlist,
              child: CustomIcon(
                wishlisted ? AppIcons.heartFilled : AppIcons.heartWhite,
                size: 26,
              ),
            ),
          ),
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(images.length, (i) {
                  final active = controller.currentImageIndex.value == i;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: active ? 18 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: active
                          ? AppColors.bgSurface
                          : AppColors.bgSurface.withValues(alpha: 0.45),
                      borderRadius: AppRadius.full,
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow({required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.paragraphSmallMedium,
              ),
            ),
            const CustomIcon(
              AppIcons.chevronRight,
              size: 18,
              color: AppColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}
