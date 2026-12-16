import 'localized_text.dart';

enum ProductCategory {
  vegetables(LocalizedText(ar: 'خضار', en: 'Vegetables'), 'cucumber'),
  fruits(LocalizedText(ar: 'فواكه', en: 'Fruits'), 'apple'),
  meat(LocalizedText(ar: 'لحوم وأسماك', en: 'Meat & fish'), 'beef-steak'),
  dairy(LocalizedText(ar: 'ألبان وبيض', en: 'Dairy & eggs'), 'milk'),
  bakery(LocalizedText(ar: 'مخبوزات', en: 'Bakery'), 'croissant'),
  drinks(LocalizedText(ar: 'مشروبات', en: 'Drinks'), 'juice'),
  pantry(LocalizedText(ar: 'مواد أساسية', en: 'Pantry'), 'cooking-oil');

  const ProductCategory(this.title, this.coverId);

  final LocalizedText title;

  /// المنتج الذي تظهر صورته على القسم.
  final String coverId;

  static ProductCategory? tryParse(String? name) =>
      values.where((category) => category.name == name).firstOrNull;
}

class Product {
  const Product({
    required this.id,
    required this.category,
    required this.name,
    required this.unit,
    required this.price,
    this.oldPrice,
  });

  /// نفس اسم ملف الصورة في assets/products.
  final String id;
  final ProductCategory category;
  final LocalizedText name;
  final LocalizedText unit;

  /// بالهللات، حتى تبقى الحسابات بدون كسور.
  final int price;

  /// السعر قبل العرض. `null` يعني ما عليه عرض.
  final int? oldPrice;

  int? get discountPercent {
    final oldPrice = this.oldPrice;
    return oldPrice == null ? null : (100 - price * 100 / oldPrice).round();
  }
}

String productImage(String id) => 'assets/products/$id.webp';
