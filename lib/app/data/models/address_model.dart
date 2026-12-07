/// Shipping / billing address entity.
class AddressModel {
  const AddressModel({
    required this.id,
    required this.recipientName,
    required this.phoneNumber,
    required this.streetLine1,
    this.streetLine2 = '',
    required this.city,
    required this.province,
    required this.postalCode,
    required this.country,
    this.label = 'Home',
    this.isDefault = false,
  });

  final String id;
  final String recipientName;
  final String phoneNumber;
  final String streetLine1;
  final String streetLine2;
  final String city;
  final String province;
  final String postalCode;
  final String country;
  final String label;
  final bool isDefault;

  String get singleLineAddress {
    final line2 = streetLine2.trim().isNotEmpty ? ', $streetLine2' : '';
    return '$streetLine1$line2, $city, $province $postalCode, $country';
  }

  AddressModel copyWith({
    String? recipientName,
    String? phoneNumber,
    String? streetLine1,
    String? streetLine2,
    String? city,
    String? province,
    String? postalCode,
    String? country,
    String? label,
    bool? isDefault,
  }) {
    return AddressModel(
      id: id,
      recipientName: recipientName ?? this.recipientName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      streetLine1: streetLine1 ?? this.streetLine1,
      streetLine2: streetLine2 ?? this.streetLine2,
      city: city ?? this.city,
      province: province ?? this.province,
      postalCode: postalCode ?? this.postalCode,
      country: country ?? this.country,
      label: label ?? this.label,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
