import 'package:get/get.dart';
import '../../home/controllers/home_controller.dart';

class MainShellController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  void switchTab(int index) {
    selectedIndex.value = index;
    if (index == 0 && Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().refreshCatalog();
    }
  }
}
