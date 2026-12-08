import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:freshfold_orders/models/order.dart';
import 'package:freshfold_orders/pricing/rounding.dart';

final orders = [
  for (final o in jsonDecode(File('assets/data/orders.json').readAsStringSync())['orders'])
    Order.fromJson(o),
];

final charged = {
  for (final line in
  File('test/fixtures/provider_settlement_nov2026.csv').readAsLinesSync().skip(1))
    line.split(',')[0]: int.parse(line.split(',')
    [1].replaceAll('.', '')),
};

List<String> mismatches(int Function(Order) total) => [
  for (final o in orders)
    if (total(o) != charged[o.id]) '${o.id}: app ${total(o)}, provider ${charged[o.id]}',
];

int candidate(Order o, {required bool perline, bool halfEven = false}){
  final bp = (o.discountPercent * 100).round();
  int net(int k){
    final d = divRound(k * bp, 10000, halfEven: halfEven);
    return k - d + divRound((k - d) * 75, 1000, halfEven: halfEven);
  }
  final lines = [ for (final i in o.items)
    (i.unitPrice * 100).round() * i.quantity];
  final goods = perline ? lines.map(net) :
      [net(lines.reduce((a, b) => a + b))];
  return goods.reduce((a, b) => a + b) +
      (o.deliveryFee * 100).round();
}

void main(){
  test('every November total matches the provider',(){
    final bad = mismatches((o) => o.total);
    print('${bad.length} of ${orders.length} orders mismatched');
    bad.take(5).forEach(print);
    expect(bad, isEmpty);
  });

  test('rounding candidates', (){
    print('B whole order, half-up: ${mismatches((o) => candidate(o, perline: false)).length}');
    print('C per line, half-even: ${mismatches((o) => candidate(o, perline: true, halfEven: true)).length}');
    print('D per line, half-up: ${mismatches((o) => candidate(o, perline: true)).length}');
  });
}