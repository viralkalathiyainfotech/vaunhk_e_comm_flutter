import 'package:get/get.dart';
import '../../../data/repositories/user_repository.dart';
import '../controllers/settings_controller.dart';

class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingsController>(
      () => SettingsController(Get.find<UserRepository>()),
    );
  }
}
