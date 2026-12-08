import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../data/static_data/legal_static_data.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../controllers/product_detail_controller.dart';

/// Full-screen Size Guide page matching Figma `Product Detail Page ~ Size guide` (`4154:13870`).
class ProductSizeGuideView extends StatefulWidget {
  const ProductSizeGuideView({super.key});

  @override
  State<ProductSizeGuideView> createState() => _ProductSizeGuideViewState();
}

class _ProductSizeGuideViewState extends State<ProductSizeGuideView> {
  static const List<String> _columns = ['IT', 'INT', 'US', 'UK', 'FR', 'DE'];
  late String _selectedInt;

  @override
  void initState() {
    super.initState();
    String initial = 'M';
    if (Get.arguments is String && (Get.arguments as String).isNotEmpty) {
      initial = Get.arguments as String;
    } else if (Get.isRegistered<ProductDetailController>()) {
      final s = Get.find<ProductDetailController>().selectedSize.value;
      if (s.isNotEmpty) initial = s;
    }
    _selectedInt = initial == 'XXL' ? '2XL' : initial;
  }

  void _selectRow(String intSize) {
    setState(() => _selectedInt = intSize);
    if (Get.isRegistered<ProductDetailController>()) {
      final mapped = intSize == '2XL' ? 'XXL' : intSize;
      Get.find<ProductDetailController>().selectSize(mapped);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rows = LegalStaticData.sizeGuideRows;

    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: const CustomAppBar(
        title: 'Size guide',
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
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.bgSurface,
                    border: Border(
                      bottom: BorderSide(color: AppColors.borderSubtle),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          color: AppColors.bgElevated,
                          border: Border(
                            top: BorderSide(color: AppColors.borderSubtle),
                          ),
                        ),
                        child: Row(
                          children: _columns
                              .map(
                                (col) => Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16,
                                    ),
                                    child: Text(
                                      col,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.paragraphSmallMedium
                                          .copyWith(
                                        color: AppColors.textPrimary,
                                        height: 1.0,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      ...rows.map((row) {
                        final intVal = row['INT'] ?? '';
                        final selected = intVal == _selectedInt;
                        return InkWell(
                          onTap: () => _selectRow(intVal),
                          child: Container(
                            decoration: BoxDecoration(
                              color: selected
                                  ? AppColors.brandSurface
                                  : AppColors.bgSurface,
                              border: const Border(
                                top: BorderSide(color: AppColors.borderSubtle),
                              ),
                            ),
                            child: Row(
                              children: _columns.map((col) {
                                final isHighlightedCell =
                                    selected && col == 'INT';
                                return Expanded(
                                  child: Container(
                                    color: isHighlightedCell
                                        ? AppColors.brandPrimary
                                        : null,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16,
                                    ),
                                    child: Text(
                                      row[col] ?? '-',
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.paragraphSmallMedium
                                          .copyWith(
                                        color: isHighlightedCell
                                            ? AppColors.textOnBrand
                                            : AppColors.textSecondary,
                                        height: 1.0,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'REGULAR FIT: WE RECOMMEND TAKING YOUR USUAL SIZE.',
                  style: AppTextStyles.paragraphMicroMedium.copyWith(
                    color: AppColors.textSecondary,
                    letterSpacing: 0.12,
                    height: 14 / 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
