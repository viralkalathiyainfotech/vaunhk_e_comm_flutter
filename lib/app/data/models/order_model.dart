import 'address_model.dart';

enum OrderStatus {
  pending,
  inTransit,
  delivered,
  cancelled,
}

enum RefundStatus {
  processing,
  completed,
  cancelled,
  failed,
}

class OrderItemModel {
  const OrderItemModel({
    required this.productId,
    required this.collection,
    required this.title,
    required this.imageAsset,
    required this.size,
    required this.color,
    required this.priceCad,
    this.quantity = 1,
    this.isCancellable = true,
  });

  final String productId;
  final String collection;
  final String title;
  final String imageAsset;
  final String size;
  final String color;
  final double priceCad;
  final int quantity;
  final bool isCancellable;
}

class TrackingStepModel {
  const TrackingStepModel({
    required this.title,
    required this.subtitle,
    required this.timestamp,
    required this.isCompleted,
    this.isCurrent = false,
  });

  final String title;
  final String subtitle;
  final String timestamp;
  final bool isCompleted;
  final bool isCurrent;
}

class RefundDetailsModel {
  const RefundDetailsModel({
    required this.refundId,
    required this.status,
    required this.amountCad,
    required this.initiatedDate,
    required this.estimatedSettlement,
    required this.destinationAccount,
    this.reason = '',
    this.timelineNotes = const [],
  });

  final String refundId;
  final RefundStatus status;
  final double amountCad;
  final String initiatedDate;
  final String estimatedSettlement;
  final String destinationAccount;
  final String reason;
  final List<String> timelineNotes;
}

class OrderModel {
  const OrderModel({
    required this.orderNumber,
    required this.placedDate,
    required this.status,
    required this.items,
    required this.subtotalCad,
    required this.shippingCad,
    required this.taxCad,
    required this.discountCad,
    required this.totalCad,
    required this.shippingAddress,
    required this.paymentSummary,
    this.trackingNumber = 'VHK-884120934-CA',
    this.carrier = 'DHL Express Atelier Priority',
    this.estimatedDelivery = 'Apr 11, 2026',
    this.trackingSteps = const [],
    this.cancellationReason,
    this.refundDetails,
  });

  final String orderNumber;
  final String placedDate;
  final OrderStatus status;
  final List<OrderItemModel> items;
  final double subtotalCad;
  final double shippingCad;
  final double taxCad;
  final double discountCad;
  final double totalCad;
  final AddressModel shippingAddress;
  final String paymentSummary;
  final String trackingNumber;
  final String carrier;
  final String estimatedDelivery;
  final List<TrackingStepModel> trackingSteps;
  final String? cancellationReason;
  final RefundDetailsModel? refundDetails;

  int get totalItemCount => items.fold(0, (sum, item) => sum + item.quantity);

  OrderModel copyWith({
    OrderStatus? status,
    String? cancellationReason,
    RefundDetailsModel? refundDetails,
  }) {
    return OrderModel(
      orderNumber: orderNumber,
      placedDate: placedDate,
      status: status ?? this.status,
      items: items,
      subtotalCad: subtotalCad,
      shippingCad: shippingCad,
      taxCad: taxCad,
      discountCad: discountCad,
      totalCad: totalCad,
      shippingAddress: shippingAddress,
      paymentSummary: paymentSummary,
      trackingNumber: trackingNumber,
      carrier: carrier,
      estimatedDelivery: estimatedDelivery,
      trackingSteps: trackingSteps,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      refundDetails: refundDetails ?? this.refundDetails,
    );
  }
}
