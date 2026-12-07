import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../data/models/product_model.dart';
import '../../../data/static_data/legal_static_data.dart';
import '../../../shared/widgets/custom_bottom_sheet.dart';

/// Modal sheets for Product Detail: Size Guide (`4154:13870`), Description, Shipping, and Care.
abstract final class ProductDetailSheets {
  static void showSizeGuide() {
    const columns = ['IT', 'INT', 'US', 'UK', 'FR', 'DE'];
    CustomBottomSheet.show<void>(
      title: 'Size Guide',
      subtitle: 'International VAUNHK Tailoring Conversion Chart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Table(
            border: TableBorder.all(color: AppColors.borderSubtle),
            children: [
              TableRow(
                decoration: const BoxDecoration(color: AppColors.bgElevated),
                children: columns
                    .map(
                      (c) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text(
                          c,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.paragraphMicroBold,
                        ),
                      ),
                    )
                    .toList(),
              ),
              ...LegalStaticData.sizeGuideRows.map(
                (row) => TableRow(
                  children: columns
                      .map(
                        (c) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Text(
                            row[c] ?? '-',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.paragraphSmallMedium,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'FIT RECOMMENDATION',
            style: AppTextStyles.paragraphMicroBold,
          ),
          const SizedBox(height: 4),
          Text(
            'All VAUNHK knitwear and outerwear silhouettes feature slightly dropped shoulders. Select your normal size for intended editorial drape.',
            style: AppTextStyles.paragraphSmall,
          ),
        ],
      ),
    );
  }

  static void showDescription(ProductModel product) {
    CustomBottomSheet.show<void>(
      title: 'Description & Provenance',
      subtitle: product.collection,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(product.description, style: AppTextStyles.paragraphSmall),
          const SizedBox(height: 16),
          Text(
            'MILL & FABRICATION',
            style: AppTextStyles.paragraphMicroBold,
          ),
          const SizedBox(height: 8),
          ...product.fabricDetails.map(
            (d) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text('• $d', style: AppTextStyles.paragraphSmall),
            ),
          ),
        ],
      ),
    );
  }

  static void showShippingDelivery() {
    CustomBottomSheet.show<void>(
      title: 'Shipping & DDP Delivery',
      subtitle: 'Complimentary Express Courier Service',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            '• Delivered Duty Paid (DDP): All Canadian duties and taxes are handled transparently with zero courier surprises upon arrival.',
            style: AppTextStyles.paragraphSmall,
          ),
          SizedBox(height: 10),
          Text(
            '• Dispatch SLA: Orders inspect and leave our Milan or Toronto Atelier within 24–48 business hours.',
            style: AppTextStyles.paragraphSmall,
          ),
          SizedBox(height: 10),
          Text(
            '• Returns: Complimentary 14-day courier pickup with unbroken VAUNHK Atelier security seal.',
            style: AppTextStyles.paragraphSmall,
          ),
        ],
      ),
    );
  }

  static void showProductCare(ProductModel product) {
    CustomBottomSheet.show<void>(
      title: 'Product Care & Atelier',
      subtitle: product.textileProvenance,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: product.careInstructions
            .map(
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text('• $c', style: AppTextStyles.paragraphSmall),
              ),
            )
            .toList(),
      ),
    );
  }
}
