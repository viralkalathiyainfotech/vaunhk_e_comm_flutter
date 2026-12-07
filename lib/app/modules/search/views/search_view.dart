import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../data/models/filter_options_model.dart';
import '../../../data/static_data/catalog_static_data.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/components/product_card.dart';
import '../../../shared/components/section_title.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_image.dart';
import '../../home/controllers/home_controller.dart';
import '../controllers/search_controller.dart';

/// Unified Search matching Figma `Search ~ Default` (`3748:96057`), Results Found (`3761:97592`), and Not Found (`3761:97273`).
class SearchView extends GetView<VaunhkSearchController> {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final homeCtrl = Get.find<HomeController>();
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      body: SafeArea(
        bottom: false,
        child: ResponsiveContainer(
          child: Column(
            children: [
              Container(
                height: 56,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: const BoxDecoration(
                  color: AppColors.bgSurface,
                  border: Border(
                    bottom: BorderSide(color: AppColors.borderSubtle),
                  ),
                ),
                child: Row(
                  children: [
                    const CustomIcon(
                      AppIcons.search,
                      size: 22,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: controller.textController,
                        onChanged: controller.onQueryChanged,
                        onSubmitted: controller.onQuerySubmitted,
                        style: AppTextStyles.paragraphDefault.copyWith(
                          color: onSurface,
                        ),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          filled: false,
                          contentPadding: EdgeInsets.zero,
                          hintText: 'Search the store',
                          hintStyle: AppTextStyles.paragraphDefault.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                    ValueListenableBuilder<TextEditingValue>(
                      valueListenable: controller.textController,
                      builder: (_, val, _) {
                        if (val.text.isEmpty) return const SizedBox.shrink();
                        return GestureDetector(
                          onTap: controller.clearSearch,
                          child: const CustomIcon(
                            AppIcons.closeMuted,
                            size: 20,
                            color: AppColors.textMuted,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Obx(() {
                  final q = controller.query.value.trim();
                  final items = controller.results;
                  if (q.isEmpty) {
                    return _buildDefaultView(context, homeCtrl);
                  }
                  if (items.isEmpty) {
                    return _buildNotFoundView(context, q, homeCtrl);
                  }
                  return _buildResultsFoundView(context, q, items, homeCtrl);
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDefaultView(BuildContext context, HomeController homeCtrl) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    const exploreCards = [
      (
        AppImages.searchBanner1,
        'NEW DROP',
        'FORM 01 // Structural Tailoring',
        'Tailoring',
      ),
      (
        AppImages.searchBanner2,
        'RUNWAY ARCHIVE',
        'SS26 Milan Lookbook',
        'Outerwear',
      ),
      (
        AppImages.searchBanner3,
        'CORE UNIFORM',
        'Biella Cashmere & Knitwear',
        'Knitwear',
      ),
      (
        AppImages.searchBanner4,
        'ATELIER LEATHER',
        'Sculptural Suede & Bags',
        'Leather Goods',
      ),
    ];

    final latest = CatalogStaticData.products.where((p) => p.isNewArrival).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 16, bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'POPULAR SEARCHES',
              style: AppTextStyles.paragraphSmallBold.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(height: 6),
          ...CatalogStaticData.popularSearches.map(
            (term) => InkWell(
              onTap: () => controller.selectSuggestion(term),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 11,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        term,
                        style: AppTextStyles.paragraphDefault.copyWith(
                          color: onSurface,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.access_time,
                      size: 18,
                      color: AppColors.textMuted,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'EXPLORE NOW',
              style: AppTextStyles.paragraphSmallBold.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 352,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: exploreCards.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, i) {
                final card = exploreCards[i];
                return GestureDetector(
                  onTap: () => Get.toNamed<void>(
                    Routes.catalog,
                    arguments: {
                      'title': card.$3,
                      'filters': FilterOptionsModel(
                        selectedCategories: {card.$4},
                      ),
                    },
                  ),
                  child: SizedBox(
                    width: 186,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomImage(
                          card.$1,
                          width: 186,
                          height: 250,
                          borderRadius: AppRadius.productImage,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          card.$2,
                          style: AppTextStyles.paragraphSmallBold.copyWith(
                            color: AppColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          card.$3,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.paragraphNav.copyWith(
                            fontSize: 16,
                            height: 22 / 16,
                            color: onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          const SectionTitle(
            eyebrow: 'EDITION // SS26',
            title: 'LATEST ARRIVALS',
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 308,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: latest.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, idx) {
                final item = latest[idx];
                return SizedBox(
                  width: 182,
                  child: ProductCard(
                    product: item,
                    imageHeight: 215,
                    onTap: () => Get.toNamed<void>(
                      Routes.productDetail,
                      arguments: item.id,
                    ),
                    onToggleWishlist: () {
                      controller.toggleWishlist(item.id);
                      homeCtrl.refreshCatalog();
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotFoundView(
    BuildContext context,
    String query,
    HomeController homeCtrl,
  ) {
    final recommended = CatalogStaticData.products.take(4).toList();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 36),
          Text(
            'No results found for “$query”. Check the spelling or use a different word or phrase.',
            textAlign: TextAlign.center,
            style: AppTextStyles.paragraphNav.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          CustomButton(
            label: 'Clear Search',
            variant: CustomButtonVariant.outline,
            size: CustomButtonSize.md,
            fullWidth: false,
            onPressed: controller.clearSearch,
          ),
          const SizedBox(height: 40),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'EXPLORE NOW',
              style: AppTextStyles.paragraphSmallBold.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 298,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: recommended.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, idx) {
                final item = recommended[idx];
                return SizedBox(
                  width: 172,
                  child: ProductCard(
                    product: item,
                    imageHeight: 205,
                    onTap: () => Get.toNamed<void>(
                      Routes.productDetail,
                      arguments: item.id,
                    ),
                    onToggleWishlist: () {
                      controller.toggleWishlist(item.id);
                      homeCtrl.refreshCatalog();
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsFoundView(
    BuildContext context,
    String query,
    List items,
    HomeController homeCtrl,
  ) {
    final cols = AppResponsive.gridColumns(context);
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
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
          )?.then((_) => controller.onQueryChanged(query)),
          onToggleWishlist: () {
            controller.toggleWishlist(product.id);
            homeCtrl.refreshCatalog();
          },
        );
      },
    );
  }
}
