import '../../domain/models/delivery_address.dart';
import '../../domain/models/grocery.dart';
import '../../domain/models/localized_text.dart';

/// بقالات تجريبية بأسماء خيالية. كل بقالة ينقصها شيء،
/// حتى يبان أن الاختيار حسب القرب والتوفر معاً.
const groceries = [
  // بريدة
  Grocery(
    id: 'nakhla',
    cityId: 'buraydah',
    name: LocalizedText(ar: 'بقالة النخلة', en: 'Al Nakhla Grocery'),
    distances: {
      'rayyan': 450,
      'safra': 1800,
      'fayziyyah': 2900,
      'iskan': 2200,
      'ufuq': 3600,
    },
    unavailable: {'beef-steak', 'fish-steak', 'mulberry', 'kiwi', 'yogurt'},
  ),
  Grocery(
    id: 'sanabel',
    cityId: 'buraydah',
    name: LocalizedText(ar: 'تموينات السنابل', en: 'Al Sanabel Supplies'),
    distances: {
      'rayyan': 1600,
      'safra': 600,
      'fayziyyah': 2100,
      'iskan': 900,
      'ufuq': 2800,
    },
    unavailable: {'fish-steak', 'mulberry', 'ice-cream'},
  ),
  Grocery(
    id: 'rukn',
    cityId: 'buraydah',
    name: LocalizedText(ar: 'بقالة ركن الحارة', en: 'Corner Grocery'),
    distances: {
      'rayyan': 2700,
      'safra': 2300,
      'fayziyyah': 500,
      'iskan': 1700,
      'ufuq': 950,
    },
    unavailable: {'mulberry', 'beef-steak', 'croissant'},
  ),
  Grocery(
    id: 'waha',
    cityId: 'buraydah',
    name: LocalizedText(ar: 'أسواق الواحة', en: 'Al Waha Market'),
    distances: {
      'rayyan': 3400,
      'safra': 3100,
      'fayziyyah': 1900,
      'iskan': 2600,
      'ufuq': 1400,
    },
    unavailable: {'arabic-bread', 'green-chili-pepper'},
  ),

  // الرياض
  Grocery(
    id: 'bayt',
    cityId: 'riyadh',
    name: LocalizedText(ar: 'بقالة أهل البيت', en: 'Home Grocery'),
    distances: {
      'narjis': 550,
      'yasmin': 1900,
      'malqa': 3300,
      'olaya': 8200,
      'rawdah': 9100,
    },
    unavailable: {'beef-steak', 'fish-steak', 'mulberry', 'honey-jar'},
  ),
  Grocery(
    id: 'ward',
    cityId: 'riyadh',
    name: LocalizedText(ar: 'تموينات الورد', en: 'Al Ward Supplies'),
    distances: {
      'narjis': 2100,
      'yasmin': 700,
      'malqa': 1500,
      'olaya': 6900,
      'rawdah': 8400,
    },
    unavailable: {'fish-steak', 'mulberry', 'kiwi'},
  ),
  Grocery(
    id: 'midan',
    cityId: 'riyadh',
    name: LocalizedText(ar: 'بقالة الميدان', en: 'Al Midan Grocery'),
    distances: {
      'narjis': 8300,
      'yasmin': 6700,
      'malqa': 7100,
      'olaya': 650,
      'rawdah': 2400,
    },
    unavailable: {'mulberry', 'chicken-meat', 'yogurt'},
  ),
  Grocery(
    id: 'bustan',
    cityId: 'riyadh',
    name: LocalizedText(ar: 'أسواق البستان', en: 'Al Bustan Market'),
    distances: {
      'narjis': 5200,
      'yasmin': 4600,
      'malqa': 4900,
      'olaya': 2300,
      'rawdah': 1200,
    },
    unavailable: {'arabic-bread', 'ice-cream'},
  ),
];

Grocery? findGrocery(String id) =>
    groceries.where((grocery) => grocery.id == id).firstOrNull;

/// أقرب بقالة فيها كل المنتجات. إذا ما فيه، يرجع البقالة اللي ينقصها
/// أقل عدد من المنتجات، والأقرب بينهم عند التساوي.
/// يرجع `null` إذا ما فيه بقالة توصل للحي.
GroceryMatch? matchGrocery(
  DeliveryAddress address,
  Iterable<String> productIds,
) {
  final matches = [
    for (final grocery in groceries)
      if (grocery.cityId == address.cityId)
        if (grocery.distances[address.districtId] case final distance?)
          GroceryMatch(
            grocery: grocery,
            distance: distance,
            missing: productIds.where(grocery.unavailable.contains).toList(),
          ),
  ];
  matches.sort((a, b) {
    final byMissing = a.missing.length.compareTo(b.missing.length);
    return byMissing != 0 ? byMissing : a.distance.compareTo(b.distance);
  });
  return matches.firstOrNull;
}
