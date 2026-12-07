/// Signed-in VAUNHK member profile & notification preferences.
class UserModel {
  const UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    this.countryCode = '+1',
    this.location = 'Toronto, Canada',
    this.memberSince = '2025',
    this.preferredCurrency = 'CAD (\$)',
    this.pushNotifications = true,
    this.orderUpdates = true,
    this.editorialDrops = false,
    this.biometricAuth = false,
    this.darkMode = false,
  });

  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNumber;
  final String countryCode;
  final String location;
  final String memberSince;
  final String preferredCurrency;
  final bool pushNotifications;
  final bool orderUpdates;
  final bool editorialDrops;
  final bool biometricAuth;
  final bool darkMode;

  String get fullName => '$firstName $lastName'.trim();

  String get initials {
    final first = firstName.isNotEmpty ? firstName[0].toUpperCase() : '';
    final last = lastName.isNotEmpty ? lastName[0].toUpperCase() : '';
    return '$first$last';
  }

  UserModel copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? countryCode,
    String? location,
    String? preferredCurrency,
    bool? pushNotifications,
    bool? orderUpdates,
    bool? editorialDrops,
    bool? biometricAuth,
    bool? darkMode,
  }) {
    return UserModel(
      id: id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      countryCode: countryCode ?? this.countryCode,
      location: location ?? this.location,
      memberSince: memberSince,
      preferredCurrency: preferredCurrency ?? this.preferredCurrency,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      orderUpdates: orderUpdates ?? this.orderUpdates,
      editorialDrops: editorialDrops ?? this.editorialDrops,
      biometricAuth: biometricAuth ?? this.biometricAuth,
      darkMode: darkMode ?? this.darkMode,
    );
  }
}
