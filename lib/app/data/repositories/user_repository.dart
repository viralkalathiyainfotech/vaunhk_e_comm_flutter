import '../models/address_model.dart';
import '../models/payment_method_model.dart';
import '../models/user_model.dart';
import '../providers/local_data_provider.dart';

/// Handles profile updates, saved addresses, saved cards, and client preferences.
class UserRepository {
  UserRepository(this._provider);

  final LocalDataProvider _provider;

  UserModel fetchProfile() => _provider.getUser();
  void updateProfile(UserModel user) => _provider.saveUser(user);

  List<AddressModel> fetchAddresses() => _provider.getAddresses();
  void saveAddresses(List<AddressModel> items) => _provider.saveAddresses(items);

  List<PaymentMethodModel> fetchPaymentMethods() =>
      _provider.getPaymentMethods();
  void savePaymentMethods(List<PaymentMethodModel> items) =>
      _provider.savePaymentMethods(items);
}
