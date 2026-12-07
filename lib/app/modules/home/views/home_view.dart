import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../data/models/filter_options_model.dart';
import '../../../data/models/product_model.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/components/product_card.dart';
import '../../../shared/components/section_title.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_image.dart';
import '../controllers/home_controller.dart';

/// Flagship Home Screen redesigned to match Figma (`3652:43859`, `3687:38400`, `3687:38654`, `3717:95214`, `3717:95742`, `3727:95812`) pixel-for-pixel.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  void _openCatalog({
    String title = 'Ready To Wear',
    FilterOptionsModel? filters,
  }) {
    Get.toNamed<void>(
      Routes.catalog,
      arguments: {
        'title': title,
        'filters': filters ?? const FilterOptionsModel(),
      },
    )?.then((_) => controller.refreshCatalog());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Obx(
          () => CustomAppBar(
            isBrandHeader: true,
            wishlistCount: controller.wishlistCount.value,
            onWishlistPressed: () => Get.toNamed<void>(Routes.wishlist)
                ?.then((_) => controller.refreshCatalog()),
          ),
        ),
      ),
      body: ResponsiveContainer(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeroSection(context),
              Container(
                color: AppColors.bgCanvas,
                padding: const EdgeInsets.only(top: 32, bottom: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      eyebrow: 'TAXONOMY // SS26',
                      title: 'EXPLORE BY DISCIPLINE',
                    ),
                    const SizedBox(height: 16),
                    _buildDisciplineStrip(),
                    const SizedBox(height: 40),
                    const SectionTitle(
                      eyebrow: 'THE VAUNHK EDIT',
                      title: 'ESSENTIAL ARTIFACTS',
                    ),
                    const SizedBox(height: 16),
                    _buildHorizontalProducts(
                      () => controller.allProducts.skip(3).take(4).toList(),
                      cardWidth: 196,
                    ),
                  ],
                ),
              ),
              Container(
                color: AppColors.bgSurface,
                padding: const EdgeInsets.only(top: 32, bottom: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      eyebrow: 'EDITION // SS26',
                      title: 'LATEST ARRIVALS',
                    ),
                    const SizedBox(height: 16),
                    _buildHorizontalProducts(
                      () => controller.latestArrivals,
                      cardWidth: 184,
                    ),
                  ],
                ),
              ),
              Container(
                color: AppColors.bgCanvas,
                padding: const EdgeInsets.only(top: 32, bottom: 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      eyebrow: 'THE STYLE EDIT / SS26',
                      title: 'EXPLORE MODERN ELEGANCE',
                    ),
                    const SizedBox(height: 12),
                    _buildStyleEditTabs(),
                    const SizedBox(height: 16),
                    _buildStyleEditGrid(context),
                  ],
                ),
              ),
              Container(
                color: AppColors.bgSurface,
                padding: const EdgeInsets.only(top: 32, bottom: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      eyebrow: 'CURATED ESSENTIALS',
                      title: 'TRENDING ARTIFACTS',
                    ),
                    const SizedBox(height: 16),
                    _buildHorizontalProducts(
                      () => controller.trendingArtifacts,
                      cardWidth: 236,
                      imageHeight: 260,
                    ),
                  ],
                ),
              ),
              _buildEditorialThreeCardSection(),
              Container(
                color: AppColors.bgSurface,
                padding: const EdgeInsets.only(top: 36, bottom: 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      eyebrow: 'FORM & DRAPE',
                      title: 'THE SARTORIAL FOUNDATION',
                    ),
                    const SizedBox(height: 16),
                    _buildHorizontalProducts(
                      () => controller.allProducts
                          .where((p) => p.sartorialLine == 'FORM' || p.releaseOrder >= 9)
                          .toList(),
                      cardWidth: 184,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    final height = AppResponsive.isSmallMobile(context) ? 470.0 : 530.0;
    return SizedBox(
      width: double.infinity,
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const CustomImage(
            AppImages.homeHero,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.35, 0.96],
                colors: [
                  Color(0x00000000),
                  Color(0xBF000000),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'RADICAL PRECISION.\nTIMELESS LUXURY.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.displayH3.copyWith(
                    fontSize: AppResponsive.isSmallMobile(context) ? 28 : 32,
                    height: 36 / 32,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textOnBrand,
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: 176,
                  height: 46,
                  child: CustomButton(
                    label: 'EXPLORE DROP',
                    variant: CustomButtonVariant.primary,
                    size: CustomButtonSize.md,
                    onPressed: () => _openCatalog(title: 'Edition // SS26'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisciplineStrip() {
    const disciplines = [
      (AppImages.homeTaxonomyBg, 'Men', 'Men', null),
      (AppImages.homeVaultMen, 'Women', 'Women', null),
      (AppImages.homeVaultWomen, 'Accessories', null, 'Leather Goods'),
      (AppImages.homeVaultCollections, 'Collection', null, null),
      (AppImages.homeVaultLookbook, 'Lookbook', null, null),
    ];

    return SizedBox(
      height: 220,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: disciplines.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final item = disciplines[index];
          return GestureDetector(
            onTap: () {
              if (item.$2 == 'Lookbook') {
                Get.toNamed<void>(Routes.lookbook);
              } else if (item.$2 == 'Collection') {
                Get.toNamed<void>(
                  Routes.vaultCategory,
                  arguments: {'key': 'collections', 'title': 'COLLECTIONS'},
                );
              } else {
                _openCatalog(
                  title: item.$2,
                  filters: FilterOptionsModel(
                    genderFilter: item.$3,
                    selectedCategories: item.$4 != null ? {item.$4!} : const {},
                  ),
                );
              }
            },
            child: SizedBox(
              width: 182,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomImage(
                    item.$1,
                    width: 182,
                    height: 182,
                    borderRadius: AppRadius.productImage,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.$2,
                    style: AppTextStyles.paragraphDefaultBold.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHorizontalProducts(
    List<ProductModel> Function() products, {
    double cardWidth = 188,
    double imageHeight = 220,
  }) {
    return Obx(() {
      final items = products();
      return SizedBox(
        height: imageHeight + 88,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          scrollDirection: Axis.horizontal,
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(width: 16),
          itemBuilder: (context, index) {
            final product = items[index];
            return SizedBox(
              width: cardWidth,
              child: ProductCard(
                product: product,
                imageHeight: imageHeight,
                onTap: () => Get.toNamed<void>(
                  Routes.productDetail,
                  arguments: product.id,
                )?.then((_) => controller.refreshCatalog()),
                onToggleWishlist: () => controller.toggleWishlist(product.id),
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildStyleEditTabs() {
    return Obx(() {
      final idx = controller.selectedStyleEditTab.value;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            _styleTab('Women', idx == 0, () => controller.selectStyleEditTab(0)),
            const SizedBox(width: 24),
            _styleTab('Men', idx == 1, () => controller.selectStyleEditTab(1)),
          ],
        ),
      );
    });
  }

  Widget _styleTab(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: active ? AppColors.brandPrimary : Colors.transparent,
                width: 1.5,
              ),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTextStyles.paragraphDefaultBold.copyWith(
              color: active ? AppColors.brandPrimary : AppColors.textMuted,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStyleEditGrid(BuildContext context) {
    const womenTiles = [
      (AppImages.homeEditionArrivals, "WOMEN'S BAGS", 'Leather Goods'),
      (AppImages.styleEdit1, "WOMEN'S READY TO WEAR", 'Outerwear'),
      (AppImages.styleEdit2, "WOMEN'S ACCESSORIES", 'Shirting'),
      (AppImages.styleEdit3, "WOMEN'S SHOES", 'Footwear'),
    ];
    const menTiles = [
      (AppImages.archiveCard1, "MEN'S BAGS", 'Leather Goods'),
      (AppImages.archiveCard2, "MEN'S READY TO WEAR", 'Outerwear'),
      (AppImages.archiveCard3, "MEN'S ACCESSORIES", 'Knitwear'),
      (AppImages.archiveCard4, "MEN'S SHOES", 'Footwear'),
    ];

    return Obx(() {
      final isWomen = controller.selectedStyleEditTab.value == 0;
      final tiles = isWomen ? womenTiles : menTiles;
      final gender = isWomen ? 'Women' : 'Men';

      return GridView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: tiles.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 24,
          crossAxisSpacing: 8,
          childAspectRatio: 0.68,
        ),
        itemBuilder: (context, index) {
          final tile = tiles[index];
          return GestureDetector(
            onTap: () => _openCatalog(
              title: tile.$2,
              filters: FilterOptionsModel(
                genderFilter: gender,
                selectedCategories: {tile.$3},
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE9EBEE),
                      borderRadius: AppRadius.productImage,
                    ),
                    child: CustomImage(
                      tile.$1,
                      borderRadius: AppRadius.productImage,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  tile.$2,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.paragraphSmallBold.copyWith(
                    fontSize: 13,
                    color: AppColors.textPrimary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          );
        },
      );
    });
  }

  Widget _buildEditorialThreeCardSection() {
    const cards = [
      (AppImages.curated2, 'LIMITED ALLOCATION', 'LIMITED ARCHIVE'),
      (AppImages.curated3, 'SS26 RUNWAY ARCHIVE', 'EDITION // SS26'),
      (AppImages.curated4, 'PERMANENT FOUNDATION PIECES', 'VAUNHK CORE'),
    ];

    return Column(
      children: cards.map((c) {
        return GestureDetector(
          onTap: () => _openCatalog(
            title: c.$2,
            filters: FilterOptionsModel(selectedCapsules: {c.$3}),
          ),
          child: SizedBox(
            height: 440,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CustomImage(c.$1, fit: BoxFit.cover),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x00000000), Color(0xB8000000)],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        c.$2,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.displayH3.copyWith(
                          color: AppColors.textOnBrand,
                          fontSize: 30,
                          height: 34 / 30,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'SHOP NOW',
                        style: AppTextStyles.uiButtonLg.copyWith(
                          color: AppColors.textOnBrand,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
