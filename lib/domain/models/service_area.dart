import 'localized_text.dart';

/// مدينة تخدمها حارتنا، وأحياؤها.
class City {
  const City({required this.id, required this.name, required this.districts});

  final String id;
  final LocalizedText name;
  final List<District> districts;
}

class District {
  const District({required this.id, required this.name});

  final String id;
  final LocalizedText name;
}
