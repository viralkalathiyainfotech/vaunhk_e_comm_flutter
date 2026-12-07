import 'package:get/get.dart';
import '../../../data/repositories/catalog_repository.dart';
import '../controllers/catalog_controller.dart';

class CatalogBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CatalogController>(
      () => CatalogController(Get.find<CatalogRepository>()),
    );
  }
}
