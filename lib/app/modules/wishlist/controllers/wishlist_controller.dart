import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/catalog_repository.dart';

class WishlistController extends GetxController {
  WishlistController(this._catalogRepository);

  final CatalogRepository _catalogRepository;

  final RxList<ProductModel> items = <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    refreshWishlist();
  }

  void refreshWishlist() {
    items.assignAll(_catalogRepository.fetchWishlistProducts());
  }

  void removeItem(String productId) {
    _catalogRepository.toggleWishlist(productId);
    refreshWishlist();
  }
}
