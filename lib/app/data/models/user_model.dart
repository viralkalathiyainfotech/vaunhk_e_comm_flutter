import 'dart:typed_data';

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
    this.gender = '',
    this.dateOfBirth = '',
    this.avatarAsset = '',
    this.avatarBytes,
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
  final String gender;
  final String dateOfBirth;
  final String avatarAsset;
  final Uint8List? avatarBytes;
  final String memberSince;
  final String preferredCurrency;
  final bool pushNotifications;
  final bool orderUpdates;
  final bool editorialDrops;
  final bool biometricAuth;
  final bool darkMode;

  bool get hasCustomAvatar => avatarBytes != null || avatarAsset.isNotEmpty;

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
    String? gender,
    String? dateOfBirth,
    String? avatarAsset,
    Uint8List? avatarBytes,
    bool clearAvatar = false,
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
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      avatarAsset: clearAvatar ? '' : (avatarAsset ?? this.avatarAsset),
      avatarBytes: clearAvatar ? null : (avatarBytes ?? this.avatarBytes),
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
