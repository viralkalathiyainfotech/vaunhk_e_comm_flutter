import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/address_model.dart';
import '../../../data/models/cart_item_model.dart';
import '../../../data/models/order_model.dart';
import '../../../data/models/payment_method_model.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/cart_repository.dart';
import '../../../data/repositories/order_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../routes/app_routes.dart';

class CartController extends GetxController {
  CartController(
    this._cartRepository,
    this._userRepository,
    this._orderRepository,
  );

  final CartRepository _cartRepository;
  final UserRepository _userRepository;
  final OrderRepository _orderRepository;

  final RxList<CartItemModel> items = <CartItemModel>[].obs;
  final Rx<PromoCodeModel?> appliedPromo = Rx<PromoCodeModel?>(null);
  final RxString promoError = ''.obs;
  final RxBool hasPromoInput = false.obs;
  final TextEditingController promoTextController = TextEditingController();

  final RxList<AddressModel> addresses = <AddressModel>[].obs;
  final Rx<AddressModel?> selectedAddress = Rx<AddressModel?>(null);

  final RxList<PaymentMethodModel> paymentMethods = <PaymentMethodModel>[].obs;
  final Rx<PaymentMethodModel?> selectedPaymentMethod =
      Rx<PaymentMethodModel?>(null);

  final RxBool acknowledgedTerms = true.obs;
  final Rx<OrderModel?> latestConfirmedOrder = Rx<OrderModel?>(null);

  @override
  void onInit() {
    super.onInit();
    promoTextController.addListener(() {
      hasPromoInput.value = promoTextController.text.trim().isNotEmpty;
    });
    loadState();
  }

  void loadState() {
    items.assignAll(_cartRepository.fetchCartItems());
    addresses.assignAll(_userRepository.fetchAddresses());
    if (addresses.isNotEmpty) {
      selectedAddress.value = addresses.firstWhere(
        (a) => a.isDefault,
        orElse: () => addresses.first,
      );
    }
    paymentMethods.assignAll(_userRepository.fetchPaymentMethods());
    if (paymentMethods.isNotEmpty) {
      selectedPaymentMethod.value = paymentMethods.firstWhere(
        (p) => p.isDefault,
        orElse: () => paymentMethods.first,
      );
    }
  }

  int get totalItemCount => items.fold(0, (sum, e) => sum + e.quantity);

  double get subtotalCad => items.fold(0.0, (sum, e) => sum + e.lineTotal);

  double get discountCad => appliedPromo.value?.computeDiscount(subtotalCad) ?? 0.0;

  double get taxableAmount => (subtotalCad - discountCad).clamp(0.0, double.infinity);

  double get shippingCad => 0.0; // Complimentary DHL Priority DDP

  double get taxCad => taxableAmount * 0.13;

  double get totalCad => taxableAmount + shippingCad + taxCad;

  void addToBag(
    ProductModel product, {
    required String size,
    required String color,
    bool openCheckout = false,
  }) {
    final existingIdx = items.indexWhere(
      (i) =>
          i.product.id == product.id &&
          i.selectedSize == size &&
          i.selectedColor == color,
    );
    if (existingIdx != -1) {
      final existing = items[existingIdx];
      items[existingIdx] = existing.copyWith(quantity: existing.quantity + 1);
    } else {
      items.add(
        CartItemModel(
          id: 'ci-${DateTime.now().millisecondsSinceEpoch}',
          product: product,
          selectedSize: size,
          selectedColor: color,
          quantity: 1,
        ),
      );
    }
    _cartRepository.saveCartItems(items);
    if (openCheckout) {
      Get.toNamed<void>(Routes.orderSummary);
    } else {
      Get.snackbar(
        'Added to Bag',
        '${product.title} ($size) added to your VAUNHK bag.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.textPrimary,
        colorText: AppColors.textOnBrand,
      );
    }
  }

  void incrementQty(String cartItemId) {
    final idx = items.indexWhere((i) => i.id == cartItemId);
    if (idx != -1) {
      items[idx] = items[idx].copyWith(quantity: items[idx].quantity + 1);
      _cartRepository.saveCartItems(items);
    }
  }

  void decrementQty(String cartItemId) {
    final idx = items.indexWhere((i) => i.id == cartItemId);
    if (idx == -1) return;
    if (items[idx].quantity > 1) {
      items[idx] = items[idx].copyWith(quantity: items[idx].quantity - 1);
      _cartRepository.saveCartItems(items);
    } else {
      removeItem(cartItemId);
    }
  }

  void removeItem(String cartItemId) {
    items.removeWhere((i) => i.id == cartItemId);
    _cartRepository.saveCartItems(items);
  }

  void applyPromoCode() {
    final raw = promoTextController.text.trim();
    if (raw.isEmpty) {
      promoError.value = 'Enter a discount code (try FLAT150)';
      return;
    }
    final match = _cartRepository.validatePromoCode(raw);
    if (match == null) {
      promoError.value = 'Code "$raw" is invalid or expired. Try FLAT150.';
      return;
    }
    appliedPromo.value = match;
    promoError.value = '';
    Get.snackbar(
      'Promo Applied',
      match.description,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void removePromoCode() {
    appliedPromo.value = null;
    promoTextController.clear();
    promoError.value = '';
  }

  void selectAddress(AddressModel address) {
    selectedAddress.value = address;
  }

  void addNewAddress(AddressModel newAddress, {String? editingId}) {
    final next = List<AddressModel>.from(addresses);
    if (newAddress.isDefault) {
      for (var i = 0; i < next.length; i++) {
        next[i] = next[i].copyWith(isDefault: false);
      }
    }
    if (editingId != null) {
      final idx = next.indexWhere((a) => a.id == editingId);
      if (idx != -1) {
        next[idx] = newAddress;
      } else {
        next.insert(0, newAddress);
      }
    } else {
      next.insert(0, newAddress);
    }
    addresses.assignAll(next);
    selectedAddress.value = newAddress;
    _userRepository.saveAddresses(next);
  }

  void selectPaymentMethod(PaymentMethodModel method) {
    selectedPaymentMethod.value = method;
  }

  void addNewPaymentMethod(PaymentMethodModel card) {
    final next = List<PaymentMethodModel>.from(paymentMethods);
    if (card.isDefault) {
      for (var i = 0; i < next.length; i++) {
        next[i] = next[i].copyWith(isDefault: false);
      }
    }
    next.insert(0, card);
    paymentMethods.assignAll(next);
    selectedPaymentMethod.value = card;
    _userRepository.savePaymentMethods(next);
  }

  void placeOrder() {
    if (items.isEmpty) return;
    if (!acknowledgedTerms.value) {
      Get.snackbar(
        'Acknowledgment Required',
        'Please acknowledge the purchase and DDP return terms before placing your order.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    final addr = selectedAddress.value ?? addresses.first;
    final pm = selectedPaymentMethod.value ?? paymentMethods.first;
    final orderNum = '#VH-${10430 + _orderRepository.fetchOrders().length}';
    final order = OrderModel(
      orderNumber: orderNum,
      placedDate: 'Apr 7, 2026',
      status: OrderStatus.pending,
      items: items
          .map(
            (c) => OrderItemModel(
              productId: c.product.id,
              collection: c.product.collection,
              title: c.product.title,
              imageAsset: c.product.primaryImage,
              size: c.selectedSize,
              color: c.selectedColor,
              priceCad: c.product.priceCad,
              quantity: c.quantity,
            ),
          )
          .toList(),
      subtotalCad: subtotalCad,
      shippingCad: shippingCad,
      taxCad: taxCad,
      discountCad: discountCad,
      totalCad: totalCad,
      shippingAddress: addr,
      paymentSummary: pm.maskedDisplay,
      trackingSteps: const [
        TrackingStepModel(
          title: 'Order Placed',
          subtitle: 'Confirmed by VAUNHK Client Concierge',
          timestamp: 'Just now',
          isCompleted: true,
          isCurrent: true,
        ),
        TrackingStepModel(
          title: 'Atelier Quality Inspection',
          subtitle: 'Scheduled for Milan inspection',
          timestamp: 'Pending',
          isCompleted: false,
        ),
        TrackingStepModel(
          title: 'Dispatched from Milan Hub',
          subtitle: 'DHL Express Priority DDP',
          timestamp: 'Pending',
          isCompleted: false,
        ),
      ],
    );

    _orderRepository.addOrder(order);
    latestConfirmedOrder.value = order;
    items.clear();
    appliedPromo.value = null;
    promoTextController.clear();
    _cartRepository.saveCartItems(const []);
    Get.offNamed<void>(Routes.orderConfirmation, arguments: order);
  }

  @override
  void onClose() {
    promoTextController.dispose();
    super.onClose();
  }
}
