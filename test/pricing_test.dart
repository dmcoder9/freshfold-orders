import 'package:flutter_test/flutter_test.dart';
import 'package:freshfold_orders/models/order.dart';

void main() {
  test('total includes VAT and delivery', () {
    final order = Order(
      id: 'FF-TEST',
      serviceType: 'Wash & Fold',
      status: 'Washing',
      zone: 'Zone A',
      pickupDate: DateTime(2026, 11, 24),
      discountPercent: 0,
      deliveryFee: 1500,
      items: const [
        OrderItem(name: 'Shirt', unitPrice: 800, quantity: 4), // 3,200
      ],
    );

    // 3,200 + 240 VAT + 1,500 delivery
    expect(order.total, 494000);
  });

  test('item count adds up quantities', () {
    final order = Order(
      id: 'FF-TEST',
      serviceType: 'Iron Only',
      status: 'Ready',
      zone: 'Zone B',
      pickupDate: DateTime(2026, 11, 24),
      discountPercent: 0,
      deliveryFee: 0,
      items: const [
        OrderItem(name: 'Shirt', unitPrice: 450, quantity: 6),
        OrderItem(name: 'Trousers', unitPrice: 500, quantity: 1),
      ],
    );

    expect(order.itemCount, 7);
  });
}
