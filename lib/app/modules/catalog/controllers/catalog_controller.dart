import 'package:get/get.dart';
import '../../../data/models/filter_options_model.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/catalog_repository.dart';

class CatalogController extends GetxController {
  CatalogController(this._catalogRepository);

  final CatalogRepository _catalogRepository;

  final RxString pageTitle = 'ALL ARTIFACTS'.obs;
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final Rx<FilterOptionsModel> filters = const FilterOptionsModel().obs;
  final Rx<SortOption> sortOption = SortOption.featured.obs;
  final RxBool isSingleColumn = false.obs;
  final RxMap<String, bool> expandedGroups = <String, bool>{
    'sartorial_line': false,
    'category': false,
    'size': false,
    'capsule': false,
    'textile': false,
    'palette': false,
    'allocation': false,
  }.obs;

  List<FilterGroup> get filterGroups => _catalogRepository.fetchFilterGroups();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      pageTitle.value = (args['title'] as String?) ?? 'ALL ARTIFACTS';
      if (args['filters'] is FilterOptionsModel) {
        filters.value = args['filters'] as FilterOptionsModel;
      }
    }
    applyFiltersAndSort();
  }

  void applyFiltersAndSort() {
    products.assignAll(
      _catalogRepository.queryProducts(
        filters: filters.value,
        sort: sortOption.value,
      ),
    );
  }

  void toggleGridMode() {
    isSingleColumn.value = !isSingleColumn.value;
  }

  void setSortOption(SortOption option) {
    sortOption.value = option;
    applyFiltersAndSort();
  }

  void toggleGroupExpanded(String groupId) {
    expandedGroups[groupId] = !(expandedGroups[groupId] ?? false);
  }

  bool isOptionSelected(String groupId, String label) {
    final f = filters.value;
    return switch (groupId) {
      'sartorial_line' => f.selectedSartorialLines.contains(label),
      'category' => f.selectedCategories.contains(label),
      'size' => f.selectedSizes.contains(label),
      'capsule' => f.selectedCapsules.contains(label),
      'textile' => f.selectedTextiles.contains(label),
      'palette' => f.selectedColors.contains(label),
      'allocation' => f.selectedAllocationStatuses.contains(label),
      _ => false,
    };
  }

  void toggleFilterOption(String groupId, String label) {
    final f = filters.value;
    Set<String> updateSet(Set<String> source) {
      final next = Set<String>.from(source);
      if (next.contains(label)) {
        next.remove(label);
      } else {
        next.add(label);
      }
      return next;
    }

    filters.value = switch (groupId) {
      'sartorial_line' => f.copyWith(
          selectedSartorialLines: updateSet(f.selectedSartorialLines),
        ),
      'category' =>
        f.copyWith(selectedCategories: updateSet(f.selectedCategories)),
      'size' => f.copyWith(selectedSizes: updateSet(f.selectedSizes)),
      'capsule' => f.copyWith(selectedCapsules: updateSet(f.selectedCapsules)),
      'textile' => f.copyWith(selectedTextiles: updateSet(f.selectedTextiles)),
      'palette' => f.copyWith(selectedColors: updateSet(f.selectedColors)),
      'allocation' => f.copyWith(
          selectedAllocationStatuses: updateSet(f.selectedAllocationStatuses),
        ),
      _ => f,
    };
    applyFiltersAndSort();
  }

  void clearGenderFilter() {
    filters.value = filters.value.copyWith(clearGender: true);
    applyFiltersAndSort();
  }

  void clearAllFilters() {
    filters.value = const FilterOptionsModel();
    applyFiltersAndSort();
  }

  void toggleWishlist(String productId) {
    _catalogRepository.toggleWishlist(productId);
    applyFiltersAndSort();
  }
}
