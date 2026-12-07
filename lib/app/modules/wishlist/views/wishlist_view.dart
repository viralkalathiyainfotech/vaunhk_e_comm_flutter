import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/components/product_card.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_states.dart';
import '../controllers/wishlist_controller.dart';

/// Wishlist screen matching Figma `3842:4439` with live add/remove & empty state.
class WishlistView extends GetView<WishlistController> {
  const WishlistView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Obx(
          () => CustomAppBar(
            title: 'Wishlist (${controller.items.length})',
          ),
        ),
      ),
      body: ResponsiveContainer(
        child: Obx(() {
          final items = controller.items;
          if (items.isEmpty) {
            return CustomEmptyState(
              title: 'Your wishlist is empty',
              description:
                  'Save curated pieces across SS26 collections to build your personal wardrobe archive.',
              iconAsset: AppIcons.heartOutline,
              actionLabel: 'Explore Collection',
              onAction: () => Get.toNamed<void>(Routes.catalog),
            );
          }

          final cols = AppResponsive.gridColumns(context);
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: cols,
              mainAxisSpacing: 20,
              crossAxisSpacing: 12,
              childAspectRatio: AppResponsive.isSmallMobile(context) ? 0.52 : 0.56,
            ),
            itemBuilder: (context, index) {
              final product = items[index];
              return ProductCard(
                product: product,
                imageHeight: 215,
                onTap: () => Get.toNamed<void>(
                  Routes.productDetail,
                  arguments: product.id,
                )?.then((_) => controller.refreshWishlist()),
                onToggleWishlist: () => controller.removeItem(product.id),
              );
            },
          );
        }),
      ),
    );
  }
}
