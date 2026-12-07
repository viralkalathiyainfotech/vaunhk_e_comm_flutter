import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/payment_method_model.dart';
import '../../../data/repositories/user_repository.dart';
import '../../cart/controllers/cart_controller.dart';

class PaymentsController extends GetxController {
  PaymentsController(this._userRepository);

  final UserRepository _userRepository;
  final RxList<PaymentMethodModel> cards = <PaymentMethodModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadCards();
  }

  void loadCards() {
    cards.assignAll(_userRepository.fetchPaymentMethods());
  }

  void addCard(PaymentMethodModel card) {
    final next = List<PaymentMethodModel>.from(cards);
    if (card.isDefault) {
      for (var i = 0; i < next.length; i++) {
        next[i] = next[i].copyWith(isDefault: false);
      }
    }
    next.insert(0, card);
    cards.assignAll(next);
    _userRepository.savePaymentMethods(next);
    if (Get.isRegistered<CartController>()) {
      Get.find<CartController>().loadState();
    }
  }

  void removeCard(String id) {
    final next = cards.where((c) => c.id != id).toList();
    cards.assignAll(next);
    _userRepository.savePaymentMethods(next);
    if (Get.isRegistered<CartController>()) {
      Get.find<CartController>().loadState();
    }
    Get.snackbar(
      'Payment Method Removed',
      'Card has been deleted from your profile.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.textPrimary,
      colorText: AppColors.textOnBrand,
    );
  }
}
