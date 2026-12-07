import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/order_model.dart';
import '../../../data/repositories/order_repository.dart';
import '../../../data/static_data/orders_static_data.dart';

class OrdersController extends GetxController {
  OrdersController(this._orderRepository);

  final OrderRepository _orderRepository;

  final RxList<OrderModel> allOrders = <OrderModel>[].obs;
  final Rx<OrderStatus?> statusFilter = Rx<OrderStatus?>(null);
  final RxString timeRangeFilter = 'All Time'.obs;

  // Cancellation flow state
  final RxSet<int> selectedItemIndices = <int>{0}.obs;
  final RxString selectedReason =
      OrdersStaticData.cancellationReasons.first.obs;
  final TextEditingController otherReasonCtrl = TextEditingController();
  final RxInt otherCharCount = 0.obs;

  // Refund status switcher for interactive demonstration of all 4 Figma refund states
  final Rx<RefundStatus> demoRefundStatus = RefundStatus.processing.obs;

  static const List<String> timeRanges = [
    'All Time',
    'Last 30 Days',
    'Last 6 Months',
    '2026',
  ];

  @override
  void onInit() {
    super.onInit();
    loadOrders();
    otherReasonCtrl.addListener(() {
      otherCharCount.value = otherReasonCtrl.text.length;
    });
  }

  void loadOrders() {
    allOrders.assignAll(_orderRepository.fetchOrders());
  }

  List<OrderModel> get filteredOrders {
    final filter = statusFilter.value;
    if (filter == null) return allOrders;
    return allOrders.where((o) => o.status == filter).toList();
  }

  void setStatusFilter(OrderStatus? status) {
    statusFilter.value = status;
  }

  void clearFilters() {
    statusFilter.value = null;
    timeRangeFilter.value = 'All Time';
  }

  OrderModel getByOrderNumber(String orderNumber) {
    return allOrders.firstWhere(
      (o) => o.orderNumber == orderNumber,
      orElse: () => allOrders.first,
    );
  }

  void toggleCancelItem(int idx) {
    if (selectedItemIndices.contains(idx)) {
      selectedItemIndices.remove(idx);
    } else {
      selectedItemIndices.add(idx);
    }
  }

  void submitCancellation(OrderModel order) {
    final finalReason = selectedReason.value == 'Other' &&
            otherReasonCtrl.text.trim().isNotEmpty
        ? otherReasonCtrl.text.trim()
        : selectedReason.value;

    _orderRepository.cancelOrder(
      orderNumber: order.orderNumber,
      reason: finalReason,
    );
    loadOrders();
    Get.back<void>();
    Get.snackbar(
      'Order Cancelled',
      'Order ${order.orderNumber} has been cancelled and refund initiated.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.textPrimary,
      colorText: AppColors.textOnBrand,
    );
  }

  @override
  void onClose() {
    otherReasonCtrl.dispose();
    super.onClose();
  }
}
