import 'dart:convert';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/delivery_address.dart';
import '../../domain/models/grocery.dart';
import '../../domain/models/order.dart';
import 'cart_repository.dart';

/// طلبات الزبون، محفوظة على الجهاز، والأحدث أولاً.
class OrdersRepository extends ChangeNotifier {
  OrdersRepository(this._prefs) : _orders = _read(_prefs.getString(_key));

  static const _key = 'orders';
  static const _firstNumber = 1001;

  final SharedPreferences _prefs;
  final List<Order> _orders;

  List<Order> get orders => List.unmodifiable(_orders);

  Order? find(int? number) =>
      _orders.where((order) => order.number == number).firstOrNull;

  /// يسجل الطلب بأسعار هذي اللحظة.
  Order place({
    required DeliveryAddress address,
    required GroceryMatch match,
    required List<CartLine> lines,
  }) {
    final order = Order(
      number: _orders.isEmpty ? _firstNumber : _orders.first.number + 1,
      createdAt: clock.now(),
      groceryId: match.grocery.id,
      address: address,
      deliveryFee: match.deliveryFee,
      lines: [
        for (final (:product, :quantity) in lines)
          OrderLine(
            productId: product.id,
            quantity: quantity,
            price: product.price,
          ),
      ],
    );
    _orders.insert(0, order);
    _save();
    return order;
  }

  /// يرجع `false` إذا المندوب طلع قبل الإلغاء.
  bool cancel(int number) {
    final index = _orders.indexWhere((order) => order.number == number);
    if (index < 0 || !_orders[index].statusAt(clock.now()).canCancel) {
      return false;
    }
    _orders[index] = _orders[index].cancelled();
    _save();
    return true;
  }

  Future<void> clear() async {
    _orders.clear();
    notifyListeners();
    await _prefs.remove(_key);
  }

  void _save() {
    notifyListeners();
    _prefs.setString(
      _key,
      jsonEncode([for (final order in _orders) order.toJson()]),
    );
  }

  static List<Order> _read(String? saved) {
    if (saved == null) return [];
    try {
      return switch (jsonDecode(saved)) {
        final List<dynamic> json =>
          json.map(Order.tryFromJson).nonNulls.toList(),
        _ => [],
      };
    } on FormatException {
      return [];
    }
  }
}
