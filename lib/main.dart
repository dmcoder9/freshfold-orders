import 'package:flutter/material.dart';

import 'screens/orders_screen.dart';

void main() => runApp(const FreshFoldApp());

class FreshFoldApp extends StatelessWidget {
  const FreshFoldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FreshFold',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1E6F5C),
        useMaterial3: true,
      ),
      home: const OrdersScreen(),
    );
  }
}
