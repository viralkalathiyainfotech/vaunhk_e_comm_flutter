import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../data/models/filter_options_model.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_icon.dart';
import '../controllers/vault_controller.dart';

/// Vault detail menu matching Figma (`3965:47644`, `3988:49205`, `3988:50291`) cleanly without subtitles.
class VaultCategoryView extends GetView<VaultController> {
  const VaultCategoryView({super.key});

  String _formatTitle(String raw) {
    if (raw.isEmpty) return '';
    return raw[0].toUpperCase() + raw.substring(1).toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    final args = (Get.arguments as Map<String, dynamic>?) ?? {};
    final key = (args['key'] as String?) ?? 'men';
    final rawTitle = (args['title'] as String?) ?? key;
    final pageTitle = _formatTitle(rawTitle);
    final sections = controller.getSectionsFor(key);
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final genderFilter =
        key == 'men' ? 'Men' : (key == 'women' ? 'Women' : null);

    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      appBar: CustomAppBar(title: pageTitle),
      body: ResponsiveContainer(
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: 24),
          itemCount: sections.length,
          itemBuilder: (context, sIdx) {
            final section = sections[sIdx];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
                  child: Text(
                    section.heading,
                    style: AppTextStyles.paragraphSmallMedium.copyWith(
                      color: AppColors.textMuted,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
                ...section.items.map((item) {
                  return Container(
                    color: AppColors.bgSurface,
                    child: InkWell(
                      onTap: () {
                        Get.toNamed<void>(
                          Routes.catalog,
                          arguments: {
                            'title': item.title,
                            'filters': FilterOptionsModel(
                              genderFilter: genderFilter,
                              selectedCategories: item.filterCategory != null
                                  ? {item.filterCategory!}
                                  : const {},
                              selectedCapsules: item.filterCollection != null
                                  ? {item.filterCollection!}
                                  : const {},
                            ),
                          },
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 18,
                        ),
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: AppColors.borderSubtle),
                            bottom: BorderSide(color: AppColors.borderSubtle),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: AppTextStyles.paragraphDefault.copyWith(
                                  color: onSurface,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const CustomIcon(
                              AppIcons.chevronRight,
                              size: 18,
                              color: AppColors.textMuted,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                if (sIdx < 2)
                  Container(
                    color: AppColors.bgSurface,
                    child: InkWell(
                      onTap: () {
                        Get.toNamed<void>(
                          Routes.catalog,
                          arguments: {
                            'title': pageTitle,
                            'filters': FilterOptionsModel(
                              genderFilter: genderFilter,
                            ),
                          },
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 18,
                        ),
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: AppColors.borderSubtle),
                            bottom: BorderSide(color: AppColors.borderSubtle),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'View All',
                                style: AppTextStyles.paragraphDefault.copyWith(
                                  color: AppColors.brandPrimary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const CustomIcon(
                              AppIcons.chevronRight,
                              size: 18,
                              color: AppColors.textMuted,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
