import 'product_model.dart';

/// Line item stored inside the user's shopping bag.
class CartItemModel {
  const CartItemModel({
    required this.id,
    required this.product,
    required this.selectedSize,
    required this.selectedColor,
    this.quantity = 1,
  });

  final String id;
  final ProductModel product;
  final String selectedSize;
  final String selectedColor;
  final int quantity;

  double get lineTotal => product.priceCad * quantity;

  CartItemModel copyWith({
    int? quantity,
    String? selectedSize,
    String? selectedColor,
  }) {
    return CartItemModel(
      id: id,
      product: product,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedColor: selectedColor ?? this.selectedColor,
      quantity: quantity ?? this.quantity,
    );
  }
}

/// Discount / promo code model (e.g. `FLAT150`).
class PromoCodeModel {
  const PromoCodeModel({
    required this.code,
    required this.description,
    this.flatDiscountCad = 0,
    this.percentDiscount = 0,
  });

  final String code;
  final String description;
  final double flatDiscountCad;
  final double percentDiscount;

  double computeDiscount(double subtotal) {
    if (flatDiscountCad > 0) {
      return flatDiscountCad > subtotal ? subtotal : flatDiscountCad;
    }
    if (percentDiscount > 0) {
      return subtotal * (percentDiscount / 100.0);
    }
    return 0;
  }
}
