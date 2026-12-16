// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'حارتنا';

  @override
  String get welcomeTitle => 'من بقالة حارتك لين باب بيتك';

  @override
  String get welcomeBody => 'اختر أغراضك، ونختار لك أقرب بقالة متوفرة فيها.';

  @override
  String get start => 'ابدأ الآن';

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String get loginHeading => 'اكتب رقم جوالك';

  @override
  String get loginBody => 'نرسل لك رمز تحقق للدخول.';

  @override
  String get phoneLabel => 'رقم الجوال';

  @override
  String get phoneError => 'الرقم لازم يكون 10 أرقام ويبدأ بـ 05';

  @override
  String get sendCode => 'إرسال الرمز';

  @override
  String get codeTitle => 'رمز التحقق';

  @override
  String get codeHeading => 'اكتب الرمز المرسل إلى';

  @override
  String get codeLabel => 'رمز التحقق';

  @override
  String codeDemoHint(String code) {
    return 'نسخة تجريبية: ما نرسل رسالة فعلية. اكتب الرمز $code';
  }

  @override
  String codeError(String code) {
    return 'الرمز غير صحيح. جرب $code';
  }

  @override
  String get confirmCode => 'تأكيد الرمز';

  @override
  String get changePhone => 'تعديل الرقم';

  @override
  String get addressTitle => 'عنوان التوصيل';

  @override
  String get addressHeading => 'وين نوصل طلبك؟';

  @override
  String get addressBody => 'نستخدم الحي عشان نلقى لك أقرب بقالة.';

  @override
  String get cityLabel => 'المدينة';

  @override
  String get cityError => 'اختر المدينة';

  @override
  String get districtLabel => 'الحي';

  @override
  String get districtError => 'اختر الحي';

  @override
  String get streetLabel => 'الشارع ورقم البيت';

  @override
  String get streetError => 'اكتب الشارع ورقم البيت';

  @override
  String get detailsLabel => 'وصف البيت (اختياري)';

  @override
  String get detailsHint => 'مثال: باب بني، مقابل المسجد';

  @override
  String get saveAddress => 'حفظ العنوان';

  @override
  String get addressSaved => 'انحفظ العنوان';

  @override
  String get editAddress => 'تعديل العنوان';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabCategories => 'الأقسام';

  @override
  String get tabCart => 'السلة';

  @override
  String get tabOrders => 'طلباتي';

  @override
  String get tabAccount => 'حسابي';

  @override
  String get language => 'اللغة';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String deliverTo(String area) {
    return 'التوصيل إلى $area';
  }

  @override
  String get search => 'البحث';

  @override
  String get searchHint => 'ابحث عن منتج';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String noResultsTitle(String query) {
    return 'ما لقينا \"$query\"';
  }

  @override
  String get noResultsBody => 'جرب كلمة أقصر أو اسم القسم، مثل خضار.';

  @override
  String get todayOffers => 'عروض اليوم';

  @override
  String get homeEssentials => 'أساسيات البيت';

  @override
  String get allCategories => 'الكل';

  @override
  String price(String amount) {
    return '$amount ر.س';
  }

  @override
  String oldPrice(String price) {
    return 'السعر قبل العرض $price';
  }

  @override
  String discount(int percent) {
    return 'خصم $percent%';
  }

  @override
  String unitPrice(String unit, String price) {
    return '$unit بـ $price';
  }

  @override
  String addOne(String name) {
    return 'أضف $name';
  }

  @override
  String removeOne(String name) {
    return 'أنقص $name';
  }

  @override
  String get cartEmptyTitle => 'سلتك فاضية';

  @override
  String get cartEmptyBody => 'أضف أغراضك وتلقاها هنا، حتى لو قفلت التطبيق.';

  @override
  String get browseProducts => 'تصفح المنتجات';

  @override
  String get productsTotal => 'مجموع المنتجات';

  @override
  String get deliveryFeeLater => 'رسوم التوصيل تظهر لك قبل تأكيد الطلب.';

  @override
  String get checkout => 'إتمام الطلب';

  @override
  String get checkoutTitle => 'تأكيد الطلب';

  @override
  String get nearestGrocery => 'أقرب بقالة فيها كل أغراضك';

  @override
  String distanceMeters(int meters) {
    return '$meters م';
  }

  @override
  String distanceKilometers(String kilometers) {
    return '$kilometers كم';
  }

  @override
  String distanceAway(String distance) {
    return 'تبعد عنك $distance';
  }

  @override
  String get change => 'تغيير';

  @override
  String get paymentLabel => 'طريقة الدفع';

  @override
  String get cashOnDelivery => 'نقداً عند الاستلام';

  @override
  String get invoiceLabel => 'الفاتورة';

  @override
  String get deliveryFee => 'رسوم التوصيل';

  @override
  String get finalTotal => 'المجموع النهائي';

  @override
  String get confirmOrder => 'تأكيد الطلب';

  @override
  String get noGroceryTitle => 'ما فيه بقالة توصل لحيك';

  @override
  String get noGroceryBody => 'جرب عنوان ثاني وبنبحث لك من جديد.';

  @override
  String get missingTitle => 'ما فيه بقالة وحدة فيها كل أغراضك';

  @override
  String missingBody(String grocery) {
    return 'أنسب لك $grocery، وينقصها:';
  }

  @override
  String get removeMissing => 'احذف الناقص وكمل';

  @override
  String get editCart => 'تعديل السلة';

  @override
  String get statusReceived => 'استلمنا طلبك';

  @override
  String get statusPreparing => 'البقالة تجهز طلبك';

  @override
  String get statusOnTheWay => 'طلبك في الطريق';

  @override
  String get statusDelivered => 'وصل طلبك';

  @override
  String get statusCancelled => 'الطلب ملغي';

  @override
  String orderNumber(int number) {
    return 'طلب رقم $number';
  }

  @override
  String dateAndTime(String date, String time) {
    return '$date، $time';
  }

  @override
  String orderSummary(int count, String total) {
    return 'عدد القطع $count، المجموع $total';
  }

  @override
  String lineQuantity(int quantity, String name) {
    return '$quantity × $name';
  }

  @override
  String get groceryLabel => 'البقالة';

  @override
  String get simulationNote =>
      'نسخة تجريبية: الحالة تتقدم لحالها خلال دقيقة تقريباً.';

  @override
  String get cancelOrder => 'إلغاء الطلب';

  @override
  String get cancelQuestion => 'تلغي الطلب؟';

  @override
  String get cancelQuestionBody => 'بنوقف تجهيز الطلب، وما تدفع شيء.';

  @override
  String get keepOrder => 'لا، خله';

  @override
  String get confirmCancel => 'نعم، ألغه';

  @override
  String get cancelTooLate => 'طلبك طلع من البقالة، وما عاد ينفع إلغاؤه.';

  @override
  String get cancelledBody => 'وقفنا تجهيز الطلب، وما عليك أي مبلغ.';

  @override
  String get ordersEmptyTitle => 'ما عندك طلبات';

  @override
  String get ordersEmptyBody => 'أول ما تطلب، تتابع طلبك من هنا.';

  @override
  String get orderNotFoundTitle => 'ما لقينا الطلب';

  @override
  String get orderNotFoundBody => 'ارجع لطلباتي واختره من القائمة.';
}
