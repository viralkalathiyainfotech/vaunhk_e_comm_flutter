import '../models/address_model.dart';
import '../models/cart_item_model.dart';
import '../models/category_model.dart';
import '../models/filter_options_model.dart';
import '../models/lookbook_model.dart';
import '../models/order_model.dart';
import '../models/payment_method_model.dart';
import '../models/product_model.dart';
import '../models/user_model.dart';
import '../static_data/catalog_static_data.dart';
import '../static_data/orders_static_data.dart';
import '../static_data/user_static_data.dart';
import '../static_data/vault_static_data.dart';

/// Local static data provider structured so future REST/GraphQL endpoints can replace it cleanly.
class LocalDataProvider {
  final List<ProductModel> _products = List.of(CatalogStaticData.products);
  final List<CartItemModel> _cartItems = UserStaticData.initialCartItems;
  final List<AddressModel> _addresses = List.of(UserStaticData.addresses);
  final List<PaymentMethodModel> _paymentMethods =
      List.of(UserStaticData.paymentMethods);
  final List<OrderModel> _orders = OrdersStaticData.initialOrders;
  UserModel _user = UserStaticData.defaultUser;

  List<ProductModel> getProducts() => List.unmodifiable(_products);
  List<CategoryModel> getVaultCategories() => VaultStaticData.vaultCategories;
  List<CategoryModel> getHomeTaxonomy() => VaultStaticData.homeTaxonomy;
  List<LookbookModel> getLookbooks() => VaultStaticData.lookbooks;
  List<FilterGroup> getFilterGroups() => CatalogStaticData.filterGroups;

  ProductModel? getProductById(String id) {
    for (final item in _products) {
      if (item.id == id) return item;
    }
    return null;
  }

  void toggleWishlist(String productId) {
    final index = _products.indexWhere((p) => p.id == productId);
    if (index != -1) {
      _products[index] =
          _products[index].copyWith(isWishlisted: !_products[index].isWishlisted);
    }
  }

  List<CartItemModel> getCartItems() => List.unmodifiable(_cartItems);

  void saveCartItems(List<CartItemModel> items) {
    _cartItems
      ..clear()
      ..addAll(items);
  }

  UserModel getUser() => _user;
  void saveUser(UserModel updated) => _user = updated;

  List<AddressModel> getAddresses() => List.unmodifiable(_addresses);
  void saveAddresses(List<AddressModel> updated) {
    _addresses
      ..clear()
      ..addAll(updated);
  }

  List<PaymentMethodModel> getPaymentMethods() =>
      List.unmodifiable(_paymentMethods);
  void savePaymentMethods(List<PaymentMethodModel> updated) {
    _paymentMethods
      ..clear()
      ..addAll(updated);
  }

  List<OrderModel> getOrders() => List.unmodifiable(_orders);
  void saveOrders(List<OrderModel> updated) {
    _orders
      ..clear()
      ..addAll(updated);
  }
}
