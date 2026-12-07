import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/static_data/catalog_static_data.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/components/product_card.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_image.dart';
import '../../../shared/widgets/custom_states.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../home/controllers/home_controller.dart';
import '../controllers/cart_controller.dart';

/// Cart Page matching Figma `4208:9148` & Empty Cart (`steps/105/media_0.png`) pixel-for-pixel.
class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final homeCtrl = Get.find<HomeController>();
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: const CustomAppBar(
        title: 'My Cart',
        showBack: false,
      ),
      body: ResponsiveContainer(
        child: Obx(() {
          final items = controller.items;
          if (items.isEmpty) {
            return _buildEmptyCart(context, homeCtrl);
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 0),
                  itemBuilder: (context, index) {
                    final cartItem = items[index];
                    return Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: AppColors.borderSubtle),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () => Get.toNamed<void>(
                              Routes.productDetail,
                              arguments: cartItem.product.id,
                            ),
                            child: Container(
                              width: 132,
                              height: 170,
                              decoration: const BoxDecoration(
                                color: Color(0xFFE9EBEE),
                                borderRadius: AppRadius.productImage,
                              ),
                              child: CustomImage(
                                cartItem.product.primaryImage,
                                width: 132,
                                height: 170,
                                borderRadius: AppRadius.productImage,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: SizedBox(
                              height: 170,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        cartItem.product.collection,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyles.paragraphMicro
                                            .copyWith(color: AppColors.textMuted),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        cartItem.product.title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyles.paragraphNav
                                            .copyWith(
                                          fontSize: 16,
                                          height: 21 / 16,
                                          color: onSurface,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          Text(
                                            'SIZE: ${cartItem.selectedSize}',
                                            style: AppTextStyles
                                                .paragraphMicroMedium
                                                .copyWith(
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                          const SizedBox(width: 14),
                                          Expanded(
                                            child: Text(
                                              cartItem.selectedColor.toUpperCase(),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: AppTextStyles
                                                  .paragraphMicroMedium
                                                  .copyWith(
                                                color: AppColors.textSecondary,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        CurrencyFormatter.formatCad(
                                          cartItem.lineTotal,
                                        ),
                                        style: AppTextStyles
                                            .paragraphDefaultBold
                                            .copyWith(
                                          color: AppColors.brandPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          InkWell(
                                            onTap: () => controller
                                                .decrementQty(cartItem.id),
                                            child: const Padding(
                                              padding: EdgeInsets.all(4),
                                              child: CustomIcon(
                                                AppIcons.minusMuted,
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 28,
                                            child: Text(
                                              '${cartItem.quantity}',
                                              textAlign: TextAlign.center,
                                              style: AppTextStyles
                                                  .paragraphDefaultBold
                                                  .copyWith(color: onSurface),
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () => controller
                                                .incrementQty(cartItem.id),
                                            child: const Padding(
                                              padding: EdgeInsets.all(4),
                                              child: CustomIcon(
                                                AppIcons.plusMuted,
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      InkWell(
                                        onTap: () =>
                                            controller.removeItem(cartItem.id),
                                        child: Text(
                                          'REMOVE',
                                          style: AppTextStyles
                                              .paragraphMicroMedium
                                              .copyWith(
                                            color: AppColors.textMuted,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Order summary',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.displayH4.copyWith(color: onSurface),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${controller.totalItemCount} ITEM',
                      style: AppTextStyles.paragraphSmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Discount code',
                  style: AppTextStyles.paragraphSmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                _buildDiscountBox(),
                const SizedBox(height: 18),
                const Divider(height: 1),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        'Subtotal',
                        style: AppTextStyles.paragraphDefaultBold
                            .copyWith(color: onSurface),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        CurrencyFormatter.formatCad(controller.subtotalCad),
                        textAlign: TextAlign.end,
                        style: AppTextStyles.paragraphDefaultBold
                            .copyWith(color: onSurface),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _calcRow('Shipping', 'CALCULATED AT CHECKOUT'),
                const SizedBox(height: 6),
                _calcRow('Duties & taxes', 'CALCULATED AT CHECKOUT'),
                if (controller.discountCad > 0) ...[
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          'Discount applied',
                          style: AppTextStyles.paragraphMicro,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          '- ${CurrencyFormatter.formatCad(controller.discountCad)}',
                          textAlign: TextAlign.end,
                          style: AppTextStyles.paragraphMicroBold.copyWith(
                            color: AppColors.stateSuccess,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 14),
                Text(
                  'Your final total will include shipping, duties and taxes calculated at checkout. All prices are in CAD.',
                  style: AppTextStyles.paragraphMicro.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 18),
                const Divider(height: 1),
                const SizedBox(height: 18),
                CustomButton(
                  label: 'PROCEED TO CHECKOUT',
                  onPressed: () => Get.toNamed<void>(Routes.orderSummary),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CustomIcon(AppIcons.securityShield, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      'Secure checkout',
                      style: AppTextStyles.paragraphSmall.copyWith(
                        color: AppColors.stateSuccess,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Center(
                  child: Text(
                    'Review your final total before payment.',
                    style: AppTextStyles.paragraphMicro.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _calcRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.paragraphMicro.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.paragraphMicro.copyWith(
              color: AppColors.textMuted,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDiscountBox() {
    final applied = controller.appliedPromo.value;
    final err = controller.promoError.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CustomTextField(
                hintText: 'ENTER CODE',
                controller: controller.promoTextController,
                errorText: err.isEmpty ? null : err,
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 108,
              child: CustomButton(
                label: applied != null ? 'REMOVE' : 'APPLY',
                variant: CustomButtonVariant.outline,
                onPressed: applied != null
                    ? controller.removePromoCode
                    : controller.applyPromoCode,
              ),
            ),
          ],
        ),
        if (applied != null) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.brandSurface,
              borderRadius: AppRadius.chip,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    '${applied.code} · ${applied.description}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.paragraphMicroBold.copyWith(
                      color: AppColors.brandPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: controller.removePromoCode,
                  child: const CustomIcon(AppIcons.closeMuted, size: 14),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildEmptyCart(BuildContext context, HomeController homeCtrl) {
    final recommended = CatalogStaticData.products.take(4).toList();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          CustomEmptyState(
            title: 'Your bag is empty',
            description:
                'Explore Edition SS26 tailoring, pure cashmere knits, and signature leather goods.',
            iconAsset: AppIcons.navCart,
            actionLabel: 'Explore New Arrivals',
            onAction: () => Get.toNamed<void>(Routes.catalog),
          ),
          const Divider(),
          const SizedBox(height: 18),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'RECOMMENDED FOR YOU',
              style: AppTextStyles.paragraphMicroBold.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 296,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: recommended.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, idx) {
                final rec = recommended[idx];
                return SizedBox(
                  width: 172,
                  child: ProductCard(
                    product: rec,
                    imageHeight: 205,
                    onTap: () => Get.toNamed<void>(
                      Routes.productDetail,
                      arguments: rec.id,
                    ),
                    onToggleWishlist: () => homeCtrl.toggleWishlist(rec.id),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
