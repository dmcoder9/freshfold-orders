import 'package:flutter/material.dart';

import '../models/order.dart';
import '../utils/format.dart';

String _percent(double value) =>
    value % 1 == 0 ? value.toInt().toString() : value.toString();

class OrderDetailScreen extends StatelessWidget {
  final Order order;

  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const bold = TextStyle(fontWeight: FontWeight.bold);

    Widget row(String label, String value, {TextStyle? style}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(child: Text(label, style: style)),
              Text(value, style: style),
            ],
          ),
        );

    return Scaffold(
      appBar: AppBar(title: Text(order.id)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(order.serviceType, style: textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('Status: ${order.status}'),
          Text(
              'Picked up: ${formatDate(order.pickupDate)} · ${order.zone}'),
          const Divider(height: 32),
          ...order.items.map(
            (item) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(item.name),
              subtitle: Text(
                  '${item.quantity} × ${formatNaira(item.unitPrice)}'),
              trailing: Text(formatNaira(item.unitPrice * item.quantity)),
            ),
          ),
          const Divider(),
          row('Subtotal', formatNaira(order.subtotal)),
          if (order.discountPercent > 0)
            row(
              'Discount (${_percent(order.discountPercent)}%)',
              '-${formatNaira(order.discount)}',
            ),
          row('VAT (7.5%)', formatNaira(order.vat)),
          row('Delivery', formatNaira(order.deliveryFee)),
          const Divider(),
          row('Total', formatNaira(order.total), style: bold),
        ],
      ),
    );
  }
}
