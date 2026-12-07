import 'package:get/get.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/lookbook_model.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/catalog_repository.dart';

class VaultController extends GetxController {
  VaultController(this._catalogRepository);

  final CatalogRepository _catalogRepository;

  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxList<LookbookModel> lookbooks = <LookbookModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    categories.assignAll(_catalogRepository.fetchVaultCategories());
    lookbooks.assignAll(_catalogRepository.fetchLookbooks());
  }

  List<VaultSectionModel> getSectionsFor(String key) =>
      _catalogRepository.fetchVaultSections(key);

  List<ProductModel> getProductsForLookbook(LookbookModel lookbook) {
    final all = _catalogRepository.fetchAllProducts();
    return all.where((p) => lookbook.productIds.contains(p.id)).toList();
  }

  void toggleWishlist(String productId) {
    _catalogRepository.toggleWishlist(productId);
    lookbooks.refresh();
  }
}
