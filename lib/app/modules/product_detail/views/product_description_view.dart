import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../data/models/product_model.dart';
import '../../../data/static_data/catalog_static_data.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../controllers/product_detail_controller.dart';

/// Full-screen Description page matching Figma `Product Detail Page ~ Discription` (`4154:13729`).
class ProductDescriptionView extends StatelessWidget {
  const ProductDescriptionView({super.key});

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
    final paragraphStyle = AppTextStyles.paragraphDefault.copyWith(
      color: AppColors.textSecondary,
      height: 26 / 16,
    );
    final productCode = item.id == 'vh-001'
        ? 'UMQE0LP1K821000'
        : 'VH-${item.id.replaceAll('vh-', '').padLeft(4, '0')}K82';
    final numericRef = item.id == 'vh-001'
        ? '813316024'
        : '8133${item.id.replaceAll('vh-', '').padLeft(5, '0')}';

    final detailLines = <String>[
      ...item.fabricDetails,
      if (item.fitNote.isNotEmpty) item.fitNote,
    ].join('\n');

    final originBlock = [
      item.textileProvenance,
      'Made in Italy',
    ].join('\n');

    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: const CustomAppBar(
        title: 'Description',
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
              children: [
                Text(item.description, style: paragraphStyle),
                const SizedBox(height: 12),
                Text('Product code $productCode', style: paragraphStyle),
                const SizedBox(height: 12),
                Text(numericRef, style: paragraphStyle),
                if (detailLines.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(detailLines, style: paragraphStyle),
                ],
                const SizedBox(height: 12),
                Text(originBlock, style: paragraphStyle),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
