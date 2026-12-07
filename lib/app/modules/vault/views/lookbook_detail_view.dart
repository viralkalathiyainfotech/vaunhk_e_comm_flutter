import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../data/models/lookbook_model.dart';
import '../../../data/static_data/vault_static_data.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/components/product_card.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_image.dart';
import '../../home/controllers/home_controller.dart';
import '../controllers/vault_controller.dart';

/// Lookbook detail screen matching Figma `4154:14836` pixel-for-pixel.
class LookbookDetailView extends GetView<VaultController> {
  const LookbookDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final LookbookModel look =
        (Get.arguments as LookbookModel?) ?? VaultStaticData.lookbooks.first;

    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: const CustomAppBar(title: 'Lookbook'),
      body: ResponsiveContainer(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomImage(
                look.imageAsset.isNotEmpty
                    ? look.imageAsset
                    : AppImages.lookbookMain,
                width: double.infinity,
                height: 520,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
              const SizedBox(height: 16),
              Obx(() {
                final _ = controller.lookbooks.length;
                final products = controller.getProductsForLookbook(look);
                final cols = AppResponsive.gridColumns(context);
                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: products.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 14,
                    childAspectRatio:
                        AppResponsive.isSmallMobile(context) ? 0.52 : 0.56,
                  ),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return ProductCard(
                      product: product,
                      imageHeight: 215,
                      showBadges: false,
                      onTap: () => Get.toNamed<void>(
                        Routes.productDetail,
                        arguments: product.id,
                      )?.then((_) {
                        controller.lookbooks.refresh();
                        if (Get.isRegistered<HomeController>()) {
                          Get.find<HomeController>().refreshCatalog();
                        }
                      }),
                      onToggleWishlist: () {
                        controller.toggleWishlist(product.id);
                        if (Get.isRegistered<HomeController>()) {
                          Get.find<HomeController>().refreshCatalog();
                        }
                      },
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
