import 'package:freshfold_orders/pricing/rounding.dart';

class OrderItem {
  final String name;
  final double unitPrice; // in naira, as sent by the backend
  final int quantity;
  int get unitKobo => (unitPrice * 100).round();
  int get lineKobo => unitKobo * quantity;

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

  int get subtotal => items.fold(0, (s, i) => s + i.lineKobo);
  int get discount => items.fold(0, (s, i) => s + _discountOn(i.lineKobo));
  int get vat => items.fold(0, (s, i) => s + divRound((i.lineKobo - _discountOn(i.lineKobo)) * 75, 1000));
  int get deliveryKobo => (deliveryFee * 100).round();

  int get total => subtotal - discount + vat + deliveryKobo;

  int _discountOn(int kobo) => divRound(kobo * (discountPercent * 100).round(), 10000);
}
