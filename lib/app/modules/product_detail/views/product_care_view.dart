import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../data/models/product_model.dart';
import '../../../data/static_data/catalog_static_data.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../controllers/product_detail_controller.dart';

/// Full-screen Product Care and Composition page matching Figma `4154:14146`.
class ProductCareView extends StatelessWidget {
  const ProductCareView({super.key});

  ProductModel _resolveProduct() {
    if (Get.arguments is ProductModel) {
      return Get.arguments as ProductModel;
    }
    if (Get.isRegistered<ProductDetailController>()) {
      return Get.find<ProductDetailController>().product.value;
    }
    return CatalogStaticData.products.first;
  }

  @override
  Widget build(BuildContext context) {
    final item = _resolveProduct();
    final bodyStyle = AppTextStyles.paragraphDefault.copyWith(
      color: AppColors.textSecondary,
      height: 26 / 16,
    );

    final fabricComposition = item.id == 'vh-001'
        ? '70% cashmere - 30% silk - exclusive of closing thread at the edge'
        : (item.fabricDetails.isNotEmpty
            ? item.fabricDetails.first
            : item.textileProvenance);

    final careLines = <String>[
      'DO NOT WASH',
      'DO NOT BLEACH',
      'DO NOT TUMBLE DRY',
      'IRON AT MAXIMUM TEMPERATURE 120°C - WITHOUT STEAM',
      'DRY CLEANING WITH HYDROCARBONS - MILD PROCESS',
      'Use A Specialist Cleaning Service Only.',
      'FABRIC: $fabricComposition',
    ];

    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: const CustomAppBar(
        title: 'Product Care and Composition',
        backgroundColor: AppColors.bgCanvas,
      ),
      body: ResponsiveContainer(
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(careLines.length, (idx) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: idx == careLines.length - 1 ? 0 : 12,
                  ),
                  child: Text(careLines[idx], style: bodyStyle),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
