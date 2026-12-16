/// عنوان التوصيل. المدينة والحي معرّفات من قائمة المناطق المخدومة،
/// حتى نقدر نحسب أقرب بقالة ونعرض الاسم بلغة المستخدم.
class DeliveryAddress {
  const DeliveryAddress({
    required this.cityId,
    required this.districtId,
    required this.street,
    this.details = '',
  });

  final String cityId;
  final String districtId;
  final String street;

  /// وصف اختياري يساعد المندوب، مثل لون الباب.
  final String details;

  Map<String, String> toJson() => {
    'cityId': cityId,
    'districtId': districtId,
    'street': street,
    'details': details,
  };

  /// يرجع `null` إذا البيانات المحفوظة ناقصة أو تالفة.
  static DeliveryAddress? tryFromJson(Object? json) {
    return switch (json) {
      {
        'cityId': final String cityId,
        'districtId': final String districtId,
        'street': final String street,
        'details': final String details,
      } =>
        DeliveryAddress(
          cityId: cityId,
          districtId: districtId,
          street: street,
          details: details,
        ),
      _ => null,
    };
  }
}
