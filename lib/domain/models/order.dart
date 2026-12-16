import 'delivery_address.dart';

/// حالات الطلب بالترتيب. التقدم محاكاة: كل حالة تبدأ بعد مدة من الطلب،
/// لأن جانب البقالة ما انبنى في هذي النسخة.
enum OrderStatus {
  received(Duration.zero),
  preparing(Duration(seconds: 15)),
  onTheWay(Duration(seconds: 40)),
  delivered(Duration(seconds: 70)),
  cancelled(null);

  const OrderStatus(this.startsAfter);

  final Duration? startsAfter;

  /// مراحل التوصيل، بدون الإلغاء.
  static const steps = [received, preparing, onTheWay, delivered];

  /// الإلغاء مسموح قبل ما يطلع المندوب.
  bool get canCancel => this == received || this == preparing;

  bool get isActive => this != delivered && this != cancelled;
}

/// منتج في الطلب بسعره وقت الشراء.
class OrderLine {
  const OrderLine({
    required this.productId,
    required this.quantity,
    required this.price,
  });

  final String productId;
  final int quantity;

  /// سعر الحبة بالهللات.
  final int price;

  int get total => price * quantity;

  Map<String, Object> toJson() => {
    'productId': productId,
    'quantity': quantity,
    'price': price,
  };

  static OrderLine? tryFromJson(Object? json) => switch (json) {
    {
      'productId': final String productId,
      'quantity': final int quantity,
      'price': final int price,
    } =>
      OrderLine(productId: productId, quantity: quantity, price: price),
    _ => null,
  };
}

class Order {
  const Order({
    required this.number,
    required this.createdAt,
    required this.groceryId,
    required this.address,
    required this.lines,
    required this.deliveryFee,
    this.isCancelled = false,
  });

  final int number;
  final DateTime createdAt;
  final String groceryId;
  final DeliveryAddress address;
  final List<OrderLine> lines;

  /// بالهللات.
  final int deliveryFee;
  final bool isCancelled;

  int get productsTotal => lines.fold(0, (sum, line) => sum + line.total);
  int get total => productsTotal + deliveryFee;
  int get itemCount => lines.fold(0, (sum, line) => sum + line.quantity);

  OrderStatus statusAt(DateTime now) {
    if (isCancelled) return OrderStatus.cancelled;
    final elapsed = now.difference(createdAt);
    return OrderStatus.steps.lastWhere(
      (status) => elapsed >= status.startsAfter!,
      orElse: () => OrderStatus.received,
    );
  }

  /// كم باقي على تغير الحالة. `null` إذا الطلب منتهي.
  Duration? untilNextStatus(DateTime now) {
    if (isCancelled) return null;
    final elapsed = now.difference(createdAt);
    for (final status in OrderStatus.steps) {
      final remaining = status.startsAfter! - elapsed;
      if (remaining > Duration.zero) return remaining;
    }
    return null;
  }

  Order cancelled() => Order(
    number: number,
    createdAt: createdAt,
    groceryId: groceryId,
    address: address,
    lines: lines,
    deliveryFee: deliveryFee,
    isCancelled: true,
  );

  Map<String, Object> toJson() => {
    'number': number,
    'createdAt': createdAt.millisecondsSinceEpoch,
    'groceryId': groceryId,
    'address': address.toJson(),
    'lines': [for (final line in lines) line.toJson()],
    'deliveryFee': deliveryFee,
    'isCancelled': isCancelled,
  };

  /// يرجع `null` إذا البيانات المحفوظة ناقصة أو تالفة.
  static Order? tryFromJson(Object? json) {
    if (json case {
      'number': final int number,
      'createdAt': final int createdAt,
      'groceryId': final String groceryId,
      'address': final Object address,
      'lines': final List<dynamic> lines,
      'deliveryFee': final int deliveryFee,
      'isCancelled': final bool isCancelled,
    }) {
      final parsedAddress = DeliveryAddress.tryFromJson(address);
      final parsedLines = lines.map(OrderLine.tryFromJson).nonNulls.toList();
      if (parsedAddress == null ||
          parsedLines.isEmpty ||
          parsedLines.length != lines.length) {
        return null;
      }
      return Order(
        number: number,
        createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
        groceryId: groceryId,
        address: parsedAddress,
        lines: parsedLines,
        deliveryFee: deliveryFee,
        isCancelled: isCancelled,
      );
    }
    return null;
  }
}
