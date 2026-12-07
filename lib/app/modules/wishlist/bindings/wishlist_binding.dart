import 'package:get/get.dart';
import '../../../data/repositories/catalog_repository.dart';
import '../controllers/wishlist_controller.dart';

class WishlistBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WishlistController>(
      () => WishlistController(Get.find<CatalogRepository>()),
    );
  }
}
