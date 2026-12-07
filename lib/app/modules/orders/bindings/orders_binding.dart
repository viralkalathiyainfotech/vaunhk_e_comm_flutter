import 'package:get/get.dart';
import '../../../data/repositories/order_repository.dart';
import '../controllers/orders_controller.dart';

class OrdersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrdersController>(
      () => OrdersController(Get.find<OrderRepository>()),
    );
  }
}
