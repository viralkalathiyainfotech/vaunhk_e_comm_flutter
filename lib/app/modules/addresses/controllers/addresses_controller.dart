import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/address_model.dart';
import '../../../data/repositories/user_repository.dart';
import '../../cart/controllers/cart_controller.dart';

class AddressesController extends GetxController {
  AddressesController(this._userRepository);

  final UserRepository _userRepository;
  final RxList<AddressModel> addresses = <AddressModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadAddresses();
  }

  void loadAddresses() {
    addresses.assignAll(_userRepository.fetchAddresses());
  }

  void saveAddress(AddressModel address, {String? editingId}) {
    final next = List<AddressModel>.from(addresses);
    if (address.isDefault) {
      for (var i = 0; i < next.length; i++) {
        next[i] = next[i].copyWith(isDefault: false);
      }
    }
    if (editingId != null) {
      final idx = next.indexWhere((a) => a.id == editingId);
      if (idx != -1) {
        next[idx] = address;
      } else {
        next.insert(0, address);
      }
    } else {
      next.insert(0, address);
    }
    addresses.assignAll(next);
    _userRepository.saveAddresses(next);
    if (Get.isRegistered<CartController>()) {
      Get.find<CartController>().loadState();
    }
  }

  void setDefaultAddress(String id) {
    final next = addresses
        .map((a) => a.copyWith(isDefault: a.id == id))
        .toList();
    addresses.assignAll(next);
    _userRepository.saveAddresses(next);
  }

  void removeAddress(String id) {
    final next = addresses.where((a) => a.id != id).toList();
    addresses.assignAll(next);
    _userRepository.saveAddresses(next);
    if (Get.isRegistered<CartController>()) {
      Get.find<CartController>().loadState();
    }
    Get.snackbar(
      'Address Removed',
      'Shipping address deleted from your profile.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.textPrimary,
      colorText: AppColors.textOnBrand,
    );
  }
}
