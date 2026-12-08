import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_shadows.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../data/static_data/catalog_static_data.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../../../shared/widgets/custom_image.dart';

/// Interactive pinch-to-zoom fullscreen gallery matching Figma `Product Gallery view` pixel-for-pixel.
class ProductGalleryView extends StatefulWidget {
  const ProductGalleryView({super.key});

  @override
  State<ProductGalleryView> createState() => _ProductGalleryViewState();
}

class _ProductGalleryViewState extends State<ProductGalleryView> {
  late final PageController _pageController;
  late final List<String> _images;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    final args = (Get.arguments as Map<String, dynamic>?) ?? {};
    final passedImages = (args['images'] as List<String>?) ?? const <String>[];
    _images = passedImages.isNotEmpty
        ? passedImages
        : CatalogStaticData.products.first.images;
    final rawIndex = (args['initialIndex'] as int?) ?? 0;
    _index = rawIndex.clamp(0, _images.length - 1);
    _pageController = PageController(initialPage: _index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int target) {
    if (target < 0 || target >= _images.length || target == _index) return;
    _pageController.animateToPage(
      target,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final canPrev = _index > 0;
    final canNext = _index < _images.length - 1;

    return Scaffold(
      backgroundColor: AppColors.bgMuted,
      body: SafeArea(
        child: ResponsiveContainer(
          maxWidth: 640,
          child: Stack(
            children: [
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.only(top: 40, bottom: 98),
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _images.length,
                    onPageChanged: (i) => setState(() => _index = i),
                    itemBuilder: (context, idx) {
                      return InteractiveViewer(
                        minScale: 1.0,
                        maxScale: 3.5,
                        child: Center(
                          child: CustomImage(
                            _images[idx],
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.contain,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                top: 8,
                left: 12,
                child: InkWell(
                  onTap: () => Get.back<void>(),
                  borderRadius: BorderRadius.circular(20),
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(
                      child: CustomIcon(
                        AppIcons.chevronLeft,
                        size: 24,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                top: 0,
                bottom: 56,
                child: Center(
                  child: _GalleryArrowButton(
                    iconPath: AppIcons.arrowLeft,
                    enabled: canPrev,
                    onTap: canPrev ? () => _goToPage(_index - 1) : null,
                  ),
                ),
              ),
              Positioned(
                right: 16,
                top: 0,
                bottom: 56,
                child: Center(
                  child: _GalleryArrowButton(
                    iconPath: AppIcons.arrowRight,
                    enabled: canNext,
                    onTap: canNext ? () => _goToPage(_index + 1) : null,
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 16),
                  child: Center(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(_images.length, (idx) {
                          final active = idx == _index;
                          return Padding(
                            padding: EdgeInsets.only(
                              right: idx == _images.length - 1 ? 0 : 8,
                            ),
                            child: GestureDetector(
                              onTap: () => _goToPage(idx),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 160),
                                width: 56,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: AppColors.bgSurface,
                                  borderRadius: BorderRadius.circular(2),
                                  border: Border.all(
                                    color: active
                                        ? AppColors.brandPrimary
                                        : AppColors.borderSubtle,
                                    width: active ? 1.5 : 1,
                                  ),
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: CustomImage(
                                  _images[idx],
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GalleryArrowButton extends StatelessWidget {
  const _GalleryArrowButton({
    required this.iconPath,
    required this.enabled,
    required this.onTap,
  });

  final String iconPath;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Ink(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: enabled
                ? AppColors.bgSurface
                : AppColors.textPrimary.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(8),
            boxShadow: enabled ? AppShadows.subtle : null,
          ),
          child: Center(
            child: CustomIcon(
              iconPath,
              size: 20,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
