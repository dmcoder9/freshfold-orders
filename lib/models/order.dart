const double vatRate = 0.075; // Nigerian VAT, 7.5%

class OrderItem {
  final String name;
  final double unitPrice; // in naira, as sent by the backend
  final int quantity;

  const OrderItem({
    required this.name,
    required this.unitPrice,
    required this.quantity,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
        name: json['name'] as String,
        unitPrice: (json['unitPrice'] as num).toDouble(),
        quantity: json['quantity'] as int,
      );
}

class Order {
  final String id;
  final String serviceType;
  final String status;
  final String zone;
  final DateTime pickupDate;
  final double discountPercent; // promo discount, e.g. 10 for 10%
  final double deliveryFee; // in naira, not subject to VAT
  final List<OrderItem> items;

  const Order({
    required this.id,
    required this.serviceType,
    required this.status,
    required this.zone,
    required this.pickupDate,
    required this.discountPercent,
    required this.deliveryFee,
    required this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json['id'] as String,
        serviceType: json['serviceType'] as String,
        status: json['status'] as String,
        zone: json['zone'] as String,
        pickupDate: DateTime.parse(json['pickupDate'] as String),
        discountPercent: (json['discountPercent'] as num).toDouble(),
        deliveryFee: (json['deliveryFee'] as num).toDouble(),
        items: (json['items'] as List<dynamic>)
            .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      items.fold(0.0, (sum, item) => sum + item.unitPrice * item.quantity);

  double get discount => subtotal * discountPercent / 100;

  double get vat => (subtotal - discount) * vatRate;

  double get total => subtotal - discount + vat + deliveryFee;
}
