import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_image.dart';
import '../controllers/vault_controller.dart';

/// Seamless 18-plate editorial Lookbook grid matching Figma `4154:14778` pixel-for-pixel.
class LookbookView extends GetView<VaultController> {
  const LookbookView({super.key});

  @override
  Widget build(BuildContext context) {
    final cols = AppResponsive.gridColumns(context);
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: const CustomAppBar(title: 'Lookbook'),
      body: ResponsiveContainer(
        child: Obx(() {
          final items = controller.lookbooks;
          return GridView.builder(
            padding: EdgeInsets.zero,
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: cols,
              mainAxisSpacing: 2,
              crossAxisSpacing: 2,
              childAspectRatio: 0.62,
            ),
            itemBuilder: (context, index) {
              final look = items[index];
              return GestureDetector(
                onTap: () => Get.toNamed<void>(
                  Routes.lookbookDetail,
                  arguments: look,
                ),
                child: CustomImage(
                  look.imageAsset,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
