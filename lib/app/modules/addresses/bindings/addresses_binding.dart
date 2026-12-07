import 'package:get/get.dart';
import '../../../data/repositories/user_repository.dart';
import '../controllers/addresses_controller.dart';

class AddressesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddressesController>(
      () => AddressesController(Get.find<UserRepository>()),
    );
  }
}
