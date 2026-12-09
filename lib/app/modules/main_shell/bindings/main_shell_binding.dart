import 'package:get/get.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/catalog_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../account/controllers/account_controller.dart';
import '../../home/controllers/home_controller.dart';
import '../../search/controllers/search_controller.dart';
import '../../vault/controllers/vault_controller.dart';
import '../controllers/main_shell_controller.dart';

class MainShellBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainShellController>(() => MainShellController());
    Get.lazyPut<HomeController>(
      () => HomeController(Get.find<CatalogRepository>()),
    );
    Get.lazyPut<VaultController>(
      () => VaultController(Get.find<CatalogRepository>()),
    );
    Get.lazyPut<VaunhkSearchController>(
      () => VaunhkSearchController(Get.find<CatalogRepository>()),
    );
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
