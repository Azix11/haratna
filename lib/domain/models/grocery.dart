import 'localized_text.dart';

/// بقالة تجهز الطلبات وتوصلها.
class Grocery {
  const Grocery({
    required this.id,
    required this.cityId,
    required this.name,
    required this.distances,
    required this.unavailable,
  });

  final String id;
  final String cityId;
  final LocalizedText name;

  /// المسافة بالمتر من البقالة إلى كل حي توصل له.
  final Map<String, int> distances;

  /// منتجات غير متوفرة عندها.
  final Set<String> unavailable;
}

/// البقالة المرشحة لطلب معين.
class GroceryMatch {
  const GroceryMatch({
    required this.grocery,
    required this.distance,
    required this.missing,
  });

  final Grocery grocery;

  /// بالمتر.
  final int distance;

  /// منتجات في السلة وما هي عند هذي البقالة.
  final List<String> missing;

  bool get hasEverything => missing.isEmpty;

  /// رسوم التوصيل بالهللات، حسب المسافة.
  int get deliveryFee => switch (distance) {
    <= 1000 => 500,
    <= 2500 => 800,
    _ => 1200,
  };
}
