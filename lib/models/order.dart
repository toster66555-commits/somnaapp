import 'cart_item.dart';

class Order {
  const Order({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.customerName,
    required this.customerPhone,
    required this.deliveryAddress,
    required this.createdAt,
    this.status = OrderStatus.pending,
  });

  final String id;
  final List<CartItem> items;
  final int totalAmount;
  final String customerName;
  final String customerPhone;
  final String deliveryAddress;
  final DateTime createdAt;
  final OrderStatus status;
}

enum OrderStatus {
  pending,
  processing,
  shipped,
  delivered,
  cancelled;

  String get displayName {
    switch (this) {
      case OrderStatus.pending:
        return 'Ожидает обработки';
      case OrderStatus.processing:
        return 'В обработке';
      case OrderStatus.shipped:
        return 'Отправлен';
      case OrderStatus.delivered:
        return 'Доставлен';
      case OrderStatus.cancelled:
        return 'Отменён';
    }
  }
}
