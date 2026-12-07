import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/catalog_repository.dart';
import '../../../data/static_data/catalog_static_data.dart';

class VaunhkSearchController extends GetxController {
  VaunhkSearchController(this._catalogRepository);

  final CatalogRepository _catalogRepository;

  final TextEditingController textController = TextEditingController();
  final RxString query = ''.obs;
  final RxList<String> recentSearches =
      List<String>.from(CatalogStaticData.recentSearches).obs;
  final RxList<ProductModel> results = <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    results.assignAll(_catalogRepository.fetchAllProducts());
  }

  void onQueryChanged(String value) {
    query.value = value;
    _performSearch();
  }

  void onQuerySubmitted(String value) {
    final trimmed = value.trim();
    if (trimmed.isNotEmpty) {
      recentSearches.remove(trimmed);
      recentSearches.insert(0, trimmed);
      if (recentSearches.length > 6) {
        recentSearches.removeLast();
      }
    }
    query.value = trimmed;
    _performSearch();
  }

  void selectSuggestion(String keyword) {
    textController.text = keyword;
    onQuerySubmitted(keyword);
  }

  void clearSearch() {
    textController.clear();
    query.value = '';
    _performSearch();
  }

  void toggleWishlist(String productId) {
    _catalogRepository.toggleWishlist(productId);
    _performSearch();
  }

  void _performSearch() {
    results.assignAll(
      _catalogRepository.queryProducts(searchQuery: query.value),
    );
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
