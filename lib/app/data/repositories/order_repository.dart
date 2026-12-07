import '../models/order_model.dart';
import '../providers/local_data_provider.dart';

/// Handles order listing, filtering, placement, and partial/full cancellation workflows.
class OrderRepository {
  OrderRepository(this._provider);

  final LocalDataProvider _provider;

  List<OrderModel> fetchOrders() => _provider.getOrders();

  void addOrder(OrderModel order) {
    final current = List<OrderModel>.from(_provider.getOrders());
    current.insert(0, order);
    _provider.saveOrders(current);
  }

  void cancelOrder({
    required String orderNumber,
    required String reason,
  }) {
    final orders = List<OrderModel>.from(_provider.getOrders());
    final idx = orders.indexWhere((o) => o.orderNumber == orderNumber);
    if (idx == -1) return;
    final target = orders[idx];
    orders[idx] = target.copyWith(
      status: OrderStatus.cancelled,
      cancellationReason: reason,
      refundDetails: RefundDetailsModel(
        refundId: 'RF-${90500 + idx}',
        status: RefundStatus.processing,
        amountCad: target.totalCad,
        initiatedDate: 'Apr 7, 2026',
        estimatedSettlement: '3–5 business days',
        destinationAccount: target.paymentSummary,
        reason: reason,
        timelineNotes: const [
          'Cancellation request confirmed immediately',
          'Full refund submitted to original payment instrument',
        ],
      ),
    );
    _provider.saveOrders(orders);
  }
}
