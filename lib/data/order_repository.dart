import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/order.dart';

/// Loads the November 2026 order export from the backend.
/// The JSON format is owned by the backend team and must not change.
class OrderRepository {
  Future<List<Order>> loadOrders() async {
    final raw = await rootBundle.loadString('assets/data/orders.json');
    final data = jsonDecode(raw) as Map<String, dynamic>;
    return (data['orders'] as List<dynamic>)
        .map((e) => Order.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
