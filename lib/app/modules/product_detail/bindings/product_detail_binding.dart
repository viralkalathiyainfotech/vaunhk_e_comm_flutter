import 'package:get/get.dart';
import '../../../data/repositories/catalog_repository.dart';
import '../controllers/product_detail_controller.dart';

class ProductDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductDetailController>(
      () => ProductDetailController(Get.find<CatalogRepository>()),
    );
  }
}
