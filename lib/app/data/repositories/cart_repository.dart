import '../models/cart_item_model.dart';
import '../providers/local_data_provider.dart';
import '../static_data/user_static_data.dart';

/// Handles local bag state, promo validation, and checkout tax calculations.
class CartRepository {
  CartRepository(this._provider);

  final LocalDataProvider _provider;

  List<CartItemModel> fetchCartItems() => _provider.getCartItems();

  void saveCartItems(List<CartItemModel> items) => _provider.saveCartItems(items);

  PromoCodeModel? validatePromoCode(String input) {
    final code = input.trim().toUpperCase();
    for (final promo in UserStaticData.promoCodes) {
      if (promo.code == code) return promo;
    }
    return null;
  }
}
