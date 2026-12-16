import '../../domain/models/localized_text.dart';
import '../../domain/models/product.dart';

/// منتجات تجريبية بأسعار تقريبية للعرض.
final catalog = List<Product>.unmodifiable([
  // خضار
  _p('tomato', _veg, 'طماطم كرزية', 'Cherry tomatoes', '500 جم', '500 g', 595),
  _p('cucumber', _veg, 'خيار', 'Cucumber', '1 كجم', '1 kg', 495),
  _p('potatoes', _veg, 'بطاطس', 'Potatoes', '1 كجم', '1 kg', 395, was: 495),
  _p('red-onions', _veg, 'بصل أحمر', 'Red onions', '1 كجم', '1 kg', 425),
  _p(
    'green-bell-pepper',
    _veg,
    'فلفل رومي أخضر',
    'Green bell pepper',
    '500 جم',
    '500 g',
    550,
  ),
  _p(
    'green-chili-pepper',
    _veg,
    'فلفل حار',
    'Green chili',
    '250 جم',
    '250 g',
    250,
  ),

  // فواكه
  _p('banana', _fruit, 'موز', 'Bananas', '1 كجم', '1 kg', 750),
  _p('apple', _fruit, 'تفاح أحمر', 'Red apples', '1 كجم', '1 kg', 895),
  _p('orange', _fruit, 'برتقال', 'Oranges', '1 كجم', '1 kg', 650),
  _p('lemon', _fruit, 'ليمون', 'Lemons', '500 جم', '500 g', 425),
  _p('kiwi', _fruit, 'كيوي', 'Kiwi', '500 جم', '500 g', 995),
  _p(
    'strawberry',
    _fruit,
    'فراولة',
    'Strawberries',
    '250 جم',
    '250 g',
    895,
    was: 1195,
  ),
  _p(
    'mulberry',
    _fruit,
    'توت أسود',
    'Black mulberries',
    '125 جم',
    '125 g',
    1195,
  ),

  // لحوم وأسماك
  _p(
    'beef-steak',
    _meat,
    'ستيك لحم بقري',
    'Beef steak',
    '500 جم',
    '500 g',
    4495,
  ),
  _p(
    'chicken-meat',
    _meat,
    'دجاجة كاملة طازجة',
    'Fresh whole chicken',
    '1 كجم',
    '1 kg',
    1895,
  ),
  _p(
    'fish-steak',
    _meat,
    'شريحة سلمون',
    'Salmon steak',
    '250 جم',
    '250 g',
    3295,
  ),

  // ألبان وبيض
  _p(
    'milk',
    _dairy,
    'حليب طازج كامل الدسم',
    'Fresh full fat milk',
    '1 لتر',
    '1 L',
    600,
  ),
  _p(
    'yogurt',
    _dairy,
    'زبادي يوناني شوباني بالتوت',
    'Chobani blueberry yogurt',
    '150 جم',
    '150 g',
    795,
  ),
  _p('cheese', _dairy, 'جبن جودة', 'Gouda cheese', '250 جم', '250 g', 1495),
  _p('eggs', _dairy, 'بيض طازج', 'Fresh eggs', '15 حبة', '15 pcs', 1195),
  _p(
    'ice-cream',
    _dairy,
    'آيسكريم ماغنوم باللوز',
    'Magnum almond ice cream',
    '440 مل',
    '440 ml',
    2295,
    was: 2795,
  ),

  // مخبوزات
  _p(
    'arabic-bread',
    _bakery,
    'خبز عربي أسمر',
    'Brown Arabic bread',
    '4 أرغفة',
    '4 pcs',
    350,
  ),
  _p('toast', _bakery, 'خبز توست أبيض', 'White toast', '600 جم', '600 g', 595),
  _p(
    'croissant',
    _bakery,
    'كرواسون بالزبدة',
    'Butter croissant',
    'حبة',
    '1 pc',
    450,
  ),

  // مشروبات
  _p('water', _drinks, 'ماء', 'Water', '1.5 لتر', '1.5 L', 195),
  _p('juice', _drinks, 'عصير برتقال', 'Orange juice', '1 لتر', '1 L', 995),
  _p(
    'soft-drinks',
    _drinks,
    'كوكاكولا',
    'Coca-Cola',
    '1.25 لتر',
    '1.25 L',
    625,
  ),
  _p(
    'nescafe-coffee',
    _drinks,
    'نسكافيه كلاسيك',
    'Nescafé Classic',
    '190 جم',
    '190 g',
    2495,
    was: 3195,
  ),

  // مواد أساسية
  _p('rice', _pantry, 'رز', 'Rice', '1 كجم', '1 kg', 895),
  _p(
    'cooking-oil',
    _pantry,
    'زيت دوار الشمس',
    'Sunflower oil',
    '1 لتر',
    '1 L',
    1395,
  ),
  _p('honey-jar', _pantry, 'عسل طبيعي', 'Honey', '250 جم', '250 g', 2495),
  _p(
    'tissue-paper-box',
    _pantry,
    'علبة مناديل',
    'Tissue box',
    'علبة',
    '1 box',
    450,
  ),
]);

final _byId = {for (final product in catalog) product.id: product};

Product? findProduct(String id) => _byId[id];

final offers = List<Product>.unmodifiable(
  catalog.where((product) => product.oldPrice != null),
);

/// أغراض يحتاجها كل بيت، تظهر في الرئيسية.
final essentials = List<Product>.unmodifiable(
  [
    'milk',
    'arabic-bread',
    'eggs',
    'water',
    'rice',
    'tomato',
  ].map((id) => _byId[id]!),
);

List<Product> productsIn(ProductCategory? category) => category == null
    ? catalog
    : [
        for (final product in catalog)
          if (product.category == category) product,
      ];

/// يبحث بالعربي والإنجليزي، في اسم المنتج واسم قسمه.
List<Product> searchProducts(String query) {
  final words = normalizeForSearch(query).split(' ');
  return [
    for (final product in catalog)
      if (words.every(_searchText(product).contains)) product,
  ];
}

String _searchText(Product product) => normalizeForSearch(
  [
    product.name.ar,
    product.name.en,
    product.category.title.ar,
    product.category.title.en,
  ].join(' '),
);

/// يوحد أشكال الحروف حتى يلقى "تفاح احمر" و"قهوه" بأي كتابة.
String normalizeForSearch(String text) => text
    .toLowerCase()
    .replaceAll(RegExp('[ً-ْـ]'), '')
    .replaceAll(RegExp('[أإآ]'), 'ا')
    .replaceAll('ة', 'ه')
    .replaceAll('ى', 'ي')
    .replaceAll('é', 'e')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

const _veg = ProductCategory.vegetables;
const _fruit = ProductCategory.fruits;
const _meat = ProductCategory.meat;
const _dairy = ProductCategory.dairy;
const _bakery = ProductCategory.bakery;
const _drinks = ProductCategory.drinks;
const _pantry = ProductCategory.pantry;

Product _p(
  String id,
  ProductCategory category,
  String nameAr,
  String nameEn,
  String unitAr,
  String unitEn,
  int price, {
  int? was,
}) => Product(
  id: id,
  category: category,
  name: LocalizedText(ar: nameAr, en: nameEn),
  unit: LocalizedText(ar: unitAr, en: unitEn),
  price: price,
  oldPrice: was,
);
