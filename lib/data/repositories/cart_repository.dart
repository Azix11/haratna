import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/product.dart';
import '../demo/catalog.dart';

typedef CartLine = ({Product product, int quantity});

/// سلة الزبون، محفوظة على الجهاز.
class CartRepository extends ChangeNotifier {
  CartRepository(this._prefs) : _quantities = _read(_prefs.getString(_key));

  static const maxQuantity = 99;
  static const _key = 'cart';

  final SharedPreferences _prefs;

  /// رقم المنتج وكميته، بترتيب الإضافة.
  final Map<String, int> _quantities;

  List<CartLine> get lines => [
    for (final MapEntry(key: id, value: quantity) in _quantities.entries)
      (product: findProduct(id)!, quantity: quantity),
  ];

  bool get isEmpty => _quantities.isEmpty;

  int get itemCount => _quantities.values.fold(0, (sum, n) => sum + n);

  /// مجموع المنتجات بالهللات، بدون التوصيل.
  int get total =>
      lines.fold(0, (sum, line) => sum + line.product.price * line.quantity);

  int quantityOf(String id) => _quantities[id] ?? 0;

  Future<void> add(String id) => _set(id, quantityOf(id) + 1);

  /// ينقص حبة، وإذا كانت الأخيرة يحذف المنتج من السلة.
  Future<void> removeOne(String id) => _set(id, quantityOf(id) - 1);

  Future<void> removeAll(Iterable<String> ids) async {
    ids.forEach(_quantities.remove);
    await _save();
  }

  Future<void> clear() async {
    _quantities.clear();
    notifyListeners();
    await _prefs.remove(_key);
  }

  Future<void> _set(String id, int quantity) async {
    if (quantity > maxQuantity || findProduct(id) == null) return;
    if (quantity <= 0) {
      _quantities.remove(id);
    } else {
      _quantities[id] = quantity;
    }
    await _save();
  }

  Future<void> _save() async {
    notifyListeners();
    await _prefs.setString(_key, jsonEncode(_quantities));
  }

  /// يتجاهل المحفوظ إذا كان تالفاً أو لمنتج ما عاد موجود.
  static Map<String, int> _read(String? saved) {
    if (saved == null) return {};
    try {
      return switch (jsonDecode(saved)) {
        final Map<String, dynamic> json => {
          for (final MapEntry(:key, :value) in json.entries)
            if (findProduct(key) != null &&
                value is int &&
                value > 0 &&
                value <= maxQuantity)
              key: value,
        },
        _ => {},
      };
    } on FormatException {
      return {};
    }
  }
}
