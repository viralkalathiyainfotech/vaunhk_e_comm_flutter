import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/filter_options_model.dart';
import '../../../shared/widgets/custom_bottom_sheet.dart';
import '../../../shared/widgets/custom_controls.dart';
import '../controllers/catalog_controller.dart';

/// Sort By bottom sheet matching Figma `Short By` options (`steps/85`).
class SortBySheet extends StatelessWidget {
  const SortBySheet({super.key, required this.controller});

  final CatalogController controller;

  static Future<void> show(CatalogController controller) {
    return CustomBottomSheet.show<void>(
      title: 'Sort By',
      child: SortBySheet(controller: controller),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final current = controller.sortOption.value;
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: SortOption.values.map((opt) {
          return CustomRadioButton<SortOption>(
            value: opt,
            groupValue: current,
            label: opt.label,
            onChanged: (val) {
              controller.setSortOption(val);
              Get.back<void>();
            },
          );
        }).toList(),
      );
    });
  }
}
