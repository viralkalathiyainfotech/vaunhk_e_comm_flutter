import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_icons.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/models/product_model.dart';
import '../widgets/custom_icon.dart';
import '../widgets/custom_image.dart';
import 'status_badge.dart';

/// Reusable Product Card matching Figma `Mini Product Card` and adapting cleanly to bounded grids/lists.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onToggleWishlist,
    this.imageHeight = 220,
    this.isWideEditorial = false,
    this.showBadges = true,
  });

  final ProductModel product;
  final VoidCallback onTap;
  final VoidCallback onToggleWishlist;
  final double imageHeight;
  final bool isWideEditorial;
  final bool showBadges;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final tagList =
        showBadges ? product.effectiveBadges : const <ProductBadgeType>[];

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final hasBoundedHeight = constraints.maxHeight.isFinite;
          final Widget imageContainer = Container(
            width: double.infinity,
            height: hasBoundedHeight
                ? null
                : (isWideEditorial ? 320 : imageHeight),
            decoration: const BoxDecoration(
              color: Color(0xFFE9EBEE),
              borderRadius: AppRadius.productImage,
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                CustomImage(
                  product.primaryImage,
                  width: double.infinity,
                  height: double.infinity,
                  borderRadius: AppRadius.productImage,
                  fit: BoxFit.cover,
                ),
                if (!product.isAvailable)
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.overlayScrim.withValues(alpha: 0.45),
                      borderRadius: AppRadius.productImage,
                    ),
                    alignment: Alignment.center,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      color: AppColors.textPrimary,
                      child: Text(
                        'SOLD OUT',
                        style: AppTextStyles.uiBadge.copyWith(
                          color: AppColors.textOnBrand,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  left: 8,
                  top: 8,
                  right: 8,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: tagList
                              .map(
                                (b) => Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: ProductTagBadge(badgeType: b),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(width: 6),
                      GestureDetector(
                        onTap: onToggleWishlist,
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: const EdgeInsets.all(2),
                          child: CustomIcon(
                            product.isWishlisted
                                ? AppIcons.heartFilled
                                : AppIcons.heartWhite,
                            size: 22,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize:
                hasBoundedHeight ? MainAxisSize.max : MainAxisSize.min,
            children: [
              if (hasBoundedHeight)
                Expanded(child: imageContainer)
              else
                imageContainer,
              const SizedBox(height: 10),
              Text(
                product.collection,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.paragraphSmallMedium.copyWith(
                  fontSize: 13,
                  height: 16 / 13,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                product.title,
                maxLines: isWideEditorial ? 2 : 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.paragraphNav.copyWith(
                  fontSize: isWideEditorial ? 17 : 15,
                  height: 20 / 15,
                  color: onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                CurrencyFormatter.formatCad(product.priceCad),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.paragraphDefaultBold.copyWith(
                  fontSize: 15,
                  height: 18 / 15,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
