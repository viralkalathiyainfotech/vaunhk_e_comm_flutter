import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../data/static_data/legal_static_data.dart';
import '../../../shared/widgets/custom_app_bar.dart';

/// Terms & Conditions / Privacy Policy expandable sections matching Figma `4062:48385`.
class LegalView extends StatelessWidget {
  const LegalView({super.key});

  @override
  Widget build(BuildContext context) {
    final title = (Get.arguments as String?) ?? 'Terms & Conditions';
    return Scaffold(
      appBar: CustomAppBar(title: title),
      body: ResponsiveContainer(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: LegalStaticData.policySections.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, idx) {
            final sec = LegalStaticData.policySections[idx];
            return ExpansionTile(
              initiallyExpanded: idx == 0,
              tilePadding: EdgeInsets.zero,
              childrenPadding: const EdgeInsets.only(bottom: 16),
              title: Text(
                sec.title,
                style: AppTextStyles.paragraphSmallBold.copyWith(
                  letterSpacing: 0.4,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  sec.summary,
                  style: AppTextStyles.paragraphMicro,
                ),
              ),
              children: sec.bodyParagraphs
                  .map(
                    (p) => Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          p,
                          style: AppTextStyles.paragraphSmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ),
    );
  }
}
