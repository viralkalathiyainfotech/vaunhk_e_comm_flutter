import '../models/address_model.dart';
import '../models/cart_item_model.dart';
import '../models/payment_method_model.dart';
import '../models/user_model.dart';
import 'catalog_static_data.dart';

/// User profile, addresses, payment instruments, promo codes, and initial bag items.
abstract final class UserStaticData {
  static const UserModel defaultUser = UserModel(
    id: 'usr-am-01',
    firstName: 'Alexandra',
    lastName: 'Morgan',
    email: 'alexandra.morgan@vaunhk.com',
    phoneNumber: '(416) 555-0194',
    countryCode: '+1',
    location: 'Toronto, Canada',
    memberSince: '2025',
    preferredCurrency: 'CAD (\$)',
    pushNotifications: true,
    orderUpdates: true,
    editorialDrops: false,
    biometricAuth: false,
    darkMode: false,
  );

  static const List<AddressModel> addresses = [
    AddressModel(
      id: 'addr-1',
      recipientName: 'Alexandra Morgan',
      phoneNumber: '+1 (416) 555-0194',
      streetLine1: '188 Yorkville Avenue, Suite 1402',
      streetLine2: 'The Hazleton Residences',
      city: 'Toronto',
      province: 'ON',
      postalCode: 'M5R 1C4',
      country: 'Canada',
      label: 'Primary Residence',
      isDefault: true,
    ),
    AddressModel(
      id: 'addr-2',
      recipientName: 'Alexandra Morgan',
      phoneNumber: '+1 (416) 555-0194',
      streetLine1: '420 King Street West, Floor 8',
      streetLine2: 'Studio B',
      city: 'Toronto',
      province: 'ON',
      postalCode: 'M5V 1L9',
      country: 'Canada',
      label: 'Atelier Studio',
      isDefault: false,
    ),
    AddressModel(
      id: 'addr-3',
      recipientName: 'Julian Vance',
      phoneNumber: '+1 (604) 555-0138',
      streetLine1: '1055 West Georgia Street',
      streetLine2: 'Penthouse 3',
      city: 'Vancouver',
      province: 'BC',
      postalCode: 'V6E 3P3',
      country: 'Canada',
      label: 'West Coast Residence',
      isDefault: false,
    ),
  ];

  static const List<PaymentMethodModel> paymentMethods = [
    PaymentMethodModel(
      id: 'pm-visa-4242',
      brand: CardBrand.visa,
      holderName: 'ALEXANDRA MORGAN',
      last4: '4242',
      expiry: '08/28',
      isDefault: true,
    ),
    PaymentMethodModel(
      id: 'pm-mc-8819',
      brand: CardBrand.mastercard,
      holderName: 'ALEXANDRA MORGAN',
      last4: '8819',
      expiry: '11/27',
      isDefault: false,
    ),
    PaymentMethodModel(
      id: 'pm-amex-1007',
      brand: CardBrand.amex,
      holderName: 'ALEXANDRA MORGAN',
      last4: '1007',
      expiry: '03/29',
      isDefault: false,
    ),
  ];

  static const List<PromoCodeModel> promoCodes = [
    PromoCodeModel(
      code: 'FLAT150',
      description: 'ATELIER CLIENT CREDIT (CAD\$ 150 OFF)',
      flatDiscountCad: 150.0,
    ),
    PromoCodeModel(
      code: 'VAUNHK10',
      description: 'SS26 SEASON PRIVILEGE (10% OFF)',
      percentDiscount: 10.0,
    ),
  ];

  /// Initial 3 bag items matching Figma `Cart Page` (`4208:9148`).
  static List<CartItemModel> get initialCartItems => [
        CartItemModel(
          id: 'ci-1',
          product: CatalogStaticData.products[0], // 910.00
          selectedSize: 'M',
          selectedColor: 'Obsidian Noir',
          quantity: 1,
        ),
        CartItemModel(
          id: 'ci-2',
          product: CatalogStaticData.products[1], // 790.00
          selectedSize: '36',
          selectedColor: 'Obsidian Noir',
          quantity: 1,
        ),
        CartItemModel(
          id: 'ci-3',
          product: CatalogStaticData.products[2], // 3420.00
          selectedSize: 'L',
          selectedColor: 'Cognac Suede / Roasted Chestnut',
          quantity: 1,
        ),
      ];
}
