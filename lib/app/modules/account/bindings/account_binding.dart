import 'package:get/get.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../controllers/account_controller.dart';

class AccountBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<AccountController>()) {
      Get.put<AccountController>(
        AccountController(
          Get.find<UserRepository>(),
          Get.find<AuthRepository>(),
        ),
        permanent: true,
      );
    }
  }
}
