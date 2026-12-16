import 'package:material_ui/material_ui.dart';

import '../../data/demo/service_areas.dart';
import '../../domain/models/delivery_address.dart';
import '../../domain/models/order.dart';
import '../../domain/saudi_phone.dart';
import '../../l10n/l10n.dart';

extension Labels on AppLocalizations {
  /// يعرض الهللات كسعر بالريال.
  String money(int halalas) => price((halalas / 100).toStringAsFixed(2));

  /// "450 م" أو "1.6 كم"
  String distance(int meters) => meters < 1000
      ? distanceMeters(meters)
      : distanceKilometers((meters / 1000).toStringAsFixed(1));

  /// "الحي، المدينة"
  String area(DeliveryAddress address) {
    final city = findCity(address.cityId);
    final district = findDistrict(city, address.districtId);
    return [
      if (district != null) district.name.of(localeName),
      if (city != null) city.name.of(localeName),
    ].join(localeName == 'en' ? ', ' : '، ');
  }

  String orderStatus(OrderStatus status) => switch (status) {
    OrderStatus.received => statusReceived,
    OrderStatus.preparing => statusPreparing,
    OrderStatus.onTheWay => statusOnTheWay,
    OrderStatus.delivered => statusDelivered,
    OrderStatus.cancelled => statusCancelled,
  };
}

/// التاريخ والوقت بلغة التطبيق، وبنفس أرقام الأسعار.
String dateTimeLabel(BuildContext context, DateTime time) {
  final format = MaterialLocalizations.of(context);
  return context.l10n.dateAndTime(
    toLatinDigits(format.formatShortDate(time)),
    format.formatTimeOfDay(TimeOfDay.fromDateTime(time)),
  );
}
