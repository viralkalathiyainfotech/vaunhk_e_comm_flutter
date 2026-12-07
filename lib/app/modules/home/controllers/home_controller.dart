import 'package:get/get.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/catalog_repository.dart';

class HomeController extends GetxController {
  HomeController(this._catalogRepository);

  final CatalogRepository _catalogRepository;

  final RxList<ProductModel> allProducts = <ProductModel>[].obs;
  final RxList<CategoryModel> taxonomyItems = <CategoryModel>[].obs;
  final RxInt selectedStyleEditTab = 0.obs; // 0 = WOMEN, 1 = MEN
  final RxInt wishlistCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    refreshCatalog();
  }

  void refreshCatalog() {
    allProducts.assignAll(_catalogRepository.fetchAllProducts());
    taxonomyItems.assignAll(_catalogRepository.fetchHomeTaxonomy());
    wishlistCount.value = allProducts.where((p) => p.isWishlisted).length;
  }

  List<ProductModel> get latestArrivals =>
      allProducts.where((p) => p.isNewArrival).toList();

  List<ProductModel> get trendingArtifacts =>
      allProducts.where((p) => p.isTrending).toList();

  List<ProductModel> get styleEditProducts {
    final targetGender = selectedStyleEditTab.value == 0 ? 'Women' : 'Men';
    return allProducts
        .where((p) => p.gender == targetGender || p.gender == 'Unisex')
        .toList();
  }

  void selectStyleEditTab(int index) {
    selectedStyleEditTab.value = index;
  }

  void toggleWishlist(String productId) {
    _catalogRepository.toggleWishlist(productId);
    refreshCatalog();
  }
}
