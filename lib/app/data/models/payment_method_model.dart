enum CardBrand { visa, mastercard, amex, applePay }

/// Saved payment instrument or checkout method.
class PaymentMethodModel {
  const PaymentMethodModel({
    required this.id,
    required this.brand,
    required this.holderName,
    required this.last4,
    required this.expiry,
    this.isDefault = false,
  });

  final String id;
  final CardBrand brand;
  final String holderName;
  final String last4;
  final String expiry;
  final bool isDefault;

  String get brandLabel {
    switch (brand) {
      case CardBrand.visa:
        return 'Visa';
      case CardBrand.mastercard:
        return 'Mastercard';
      case CardBrand.amex:
        return 'American Express';
      case CardBrand.applePay:
        return 'Apple Pay';
    }
  }

  String get maskedDisplay => '$brandLabel ending in $last4';

  PaymentMethodModel copyWith({bool? isDefault}) {
    return PaymentMethodModel(
      id: id,
      brand: brand,
      holderName: holderName,
      last4: last4,
      expiry: expiry,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
