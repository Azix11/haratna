import '../../domain/models/localized_text.dart';
import '../../domain/models/service_area.dart';

/// المناطق المخدومة في النسخة التجريبية.
const serviceAreas = [
  City(
    id: 'buraydah',
    name: LocalizedText(ar: 'بريدة', en: 'Buraydah'),
    districts: [
      District(
        id: 'rayyan',
        name: LocalizedText(ar: 'الريان', en: 'Ar Rayyan'),
      ),
      District(
        id: 'safra',
        name: LocalizedText(ar: 'الصفراء', en: 'As Safra'),
      ),
      District(
        id: 'fayziyyah',
        name: LocalizedText(ar: 'الفايزية', en: 'Al Fayziyyah'),
      ),
      District(
        id: 'iskan',
        name: LocalizedText(ar: 'الإسكان', en: 'Al Iskan'),
      ),
      District(
        id: 'ufuq',
        name: LocalizedText(ar: 'الأفق', en: 'Al Ufuq'),
      ),
    ],
  ),
  City(
    id: 'riyadh',
    name: LocalizedText(ar: 'الرياض', en: 'Riyadh'),
    districts: [
      District(
        id: 'narjis',
        name: LocalizedText(ar: 'النرجس', en: 'An Narjis'),
      ),
      District(
        id: 'yasmin',
        name: LocalizedText(ar: 'الياسمين', en: 'Al Yasmin'),
      ),
      District(
        id: 'malqa',
        name: LocalizedText(ar: 'الملقا', en: 'Al Malqa'),
      ),
      District(
        id: 'olaya',
        name: LocalizedText(ar: 'العليا', en: 'Al Olaya'),
      ),
      District(
        id: 'rawdah',
        name: LocalizedText(ar: 'الروضة', en: 'Ar Rawdah'),
      ),
    ],
  ),
];

City? findCity(String? id) {
  for (final city in serviceAreas) {
    if (city.id == id) return city;
  }
  return null;
}

District? findDistrict(City? city, String? id) {
  for (final district in city?.districts ?? const <District>[]) {
    if (district.id == id) return district;
  }
  return null;
}
