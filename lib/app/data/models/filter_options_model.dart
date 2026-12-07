import 'package:flutter/material.dart';

/// Sort options matching Figma `Short By` bottom sheet.
enum SortOption {
  featured('Featured'),
  mostRelevant('Most relevant'),
  bestSelling('Best selling'),
  alphaAsc('Alphabetically, A-Z'),
  alphaDesc('Alphabetically, Z-A'),
  priceLowToHigh('Price, low to high'),
  priceHighToLow('Price, high to low'),
  dateOldToNew('Date, old to new'),
  dateNewToOld('Date, new to old');

  const SortOption(this.label);
  final String label;
}

class FilterFacetItem {
  const FilterFacetItem({
    required this.label,
    required this.count,
    this.swatchColor,
  });

  final String label;
  final int count;
  final Color? swatchColor;
}

class FilterGroup {
  const FilterGroup({
    required this.id,
    required this.title,
    required this.options,
  });

  final String id;
  final String title;
  final List<FilterFacetItem> options;
}

/// Active filters applied to PLP & Search results.
class FilterOptionsModel {
  const FilterOptionsModel({
    this.selectedSartorialLines = const {},
    this.selectedCategories = const {},
    this.selectedSizes = const {},
    this.selectedCapsules = const {},
    this.selectedTextiles = const {},
    this.selectedColors = const {},
    this.selectedAllocationStatuses = const {},
    this.genderFilter,
  });

  final Set<String> selectedSartorialLines;
  final Set<String> selectedCategories;
  final Set<String> selectedSizes;
  final Set<String> selectedCapsules;
  final Set<String> selectedTextiles;
  final Set<String> selectedColors;
  final Set<String> selectedAllocationStatuses;
  final String? genderFilter;

  int get activeCount =>
      selectedSartorialLines.length +
      selectedCategories.length +
      selectedSizes.length +
      selectedCapsules.length +
      selectedTextiles.length +
      selectedColors.length +
      selectedAllocationStatuses.length +
      (genderFilter != null ? 1 : 0);

  bool get isEmpty => activeCount == 0;

  FilterOptionsModel copyWith({
    Set<String>? selectedSartorialLines,
    Set<String>? selectedCategories,
    Set<String>? selectedSizes,
    Set<String>? selectedCapsules,
    Set<String>? selectedTextiles,
    Set<String>? selectedColors,
    Set<String>? selectedAllocationStatuses,
    String? genderFilter,
    bool clearGender = false,
  }) {
    return FilterOptionsModel(
      selectedSartorialLines: selectedSartorialLines ?? this.selectedSartorialLines,
      selectedCategories: selectedCategories ?? this.selectedCategories,
      selectedSizes: selectedSizes ?? this.selectedSizes,
      selectedCapsules: selectedCapsules ?? this.selectedCapsules,
      selectedTextiles: selectedTextiles ?? this.selectedTextiles,
      selectedColors: selectedColors ?? this.selectedColors,
      selectedAllocationStatuses:
          selectedAllocationStatuses ?? this.selectedAllocationStatuses,
      genderFilter: clearGender ? null : (genderFilter ?? this.genderFilter),
    );
  }
}
