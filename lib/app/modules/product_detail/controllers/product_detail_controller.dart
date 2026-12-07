import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/catalog_repository.dart';
import '../../../data/static_data/catalog_static_data.dart';
import '../../cart/controllers/cart_controller.dart';

class ProductDetailController extends GetxController {
  ProductDetailController(this._catalogRepository);

  final CatalogRepository _catalogRepository;

  final Rx<ProductModel> product = CatalogStaticData.products.first.obs;
  final RxInt currentImageIndex = 0.obs;
  final RxInt selectedColorIndex = 0.obs;
  final RxString selectedSize = ''.obs;
  final RxList<ProductModel> trendingProducts = <ProductModel>[].obs;

  final RxBool descExpanded = true.obs;
  final RxBool deliveryExpanded = false.obs;
  final RxBool careExpanded = false.obs;

  @override
  void onInit() {
    super.onInit();
    final argId = Get.arguments as String?;
    loadProduct(argId ?? CatalogStaticData.products.first.id);
  }

  void loadProduct(String id) {
    final found =
        _catalogRepository.fetchProductById(id) ?? CatalogStaticData.products.first;
    product.value = found;
    currentImageIndex.value = 0;
    selectedColorIndex.value = 0;
    selectedSize.value = found.sizes.firstWhere(
      (s) => !found.unavailableSizes.contains(s),
      orElse: () => found.sizes.isNotEmpty ? found.sizes.first : '',
    );
    trendingProducts.assignAll(
      _catalogRepository
          .fetchAllProducts()
          .where((p) => p.id != found.id && p.isTrending)
          .toList(),
    );
  }

  String get selectedColorName {
    final variants = product.value.colorVariants;
    if (variants.isEmpty) return 'Obsidian Noir';
    return variants[selectedColorIndex.value.clamp(0, variants.length - 1)].name;
  }

  bool get canPurchase =>
      product.value.isAvailable &&
      selectedSize.value.isNotEmpty &&
      !product.value.unavailableSizes.contains(selectedSize.value);

  void selectSize(String size) {
    if (product.value.unavailableSizes.contains(size)) return;
    selectedSize.value = size;
  }

  void selectColor(int index) {
    selectedColorIndex.value = index;
  }

  void toggleWishlist() {
    _catalogRepository.toggleWishlist(product.value.id);
    loadProduct(product.value.id);
  }

  void addToBag({bool checkoutImmediately = false}) {
    if (!canPurchase) return;
    Get.find<CartController>().addToBag(
      product.value,
      size: selectedSize.value,
      color: selectedColorName,
      openCheckout: checkoutImmediately,
    );
  }
}
