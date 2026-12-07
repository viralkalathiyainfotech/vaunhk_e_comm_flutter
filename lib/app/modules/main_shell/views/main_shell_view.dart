import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../shared/widgets/custom_navigation_bar.dart';
import '../../account/views/my_account_view.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../cart/views/cart_view.dart';
import '../../home/views/home_view.dart';
import '../../search/views/search_view.dart';
import '../../vault/views/vault_view.dart';
import '../controllers/main_shell_controller.dart';

/// Persistent 5-tab application shell matching Home / Vault / Search / Cart / Profile.
class MainShellView extends GetView<MainShellController> {
  const MainShellView({super.key});

  static const List<Widget> _pages = [
    HomeView(),
    VaultView(),
    SearchView(),
    CartView(),
    MyAccountView(showBack: false),
  ];

  @override
  Widget build(BuildContext context) {
    final cartCtrl = Get.find<CartController>();
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: _pages,
        ),
      ),
      bottomNavigationBar: Obx(
        () => CustomNavigationBar(
          currentIndex: controller.selectedIndex.value,
          cartBadgeCount: cartCtrl.totalItemCount,
          onTap: controller.switchTab,
        ),
      ),
    );
  }
}
