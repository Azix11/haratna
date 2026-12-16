import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In ar, this message translates to:
  /// **'حارتنا'**
  String get appName;

  /// No description provided for @welcomeTitle.
  ///
  /// In ar, this message translates to:
  /// **'من بقالة حارتك لين باب بيتك'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In ar, this message translates to:
  /// **'اختر أغراضك، ونختار لك أقرب بقالة متوفرة فيها.'**
  String get welcomeBody;

  /// No description provided for @start.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الآن'**
  String get start;

  /// No description provided for @loginTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginTitle;

  /// No description provided for @loginHeading.
  ///
  /// In ar, this message translates to:
  /// **'اكتب رقم جوالك'**
  String get loginHeading;

  /// No description provided for @loginBody.
  ///
  /// In ar, this message translates to:
  /// **'نرسل لك رمز تحقق للدخول.'**
  String get loginBody;

  /// No description provided for @phoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال'**
  String get phoneLabel;

  /// No description provided for @phoneError.
  ///
  /// In ar, this message translates to:
  /// **'الرقم لازم يكون 10 أرقام ويبدأ بـ 05'**
  String get phoneError;

  /// No description provided for @sendCode.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الرمز'**
  String get sendCode;

  /// No description provided for @codeTitle.
  ///
  /// In ar, this message translates to:
  /// **'رمز التحقق'**
  String get codeTitle;

  /// No description provided for @codeHeading.
  ///
  /// In ar, this message translates to:
  /// **'اكتب الرمز المرسل إلى'**
  String get codeHeading;

  /// No description provided for @codeLabel.
  ///
  /// In ar, this message translates to:
  /// **'رمز التحقق'**
  String get codeLabel;

  /// No description provided for @codeDemoHint.
  ///
  /// In ar, this message translates to:
  /// **'نسخة تجريبية: ما نرسل رسالة فعلية. اكتب الرمز {code}'**
  String codeDemoHint(String code);

  /// No description provided for @codeError.
  ///
  /// In ar, this message translates to:
  /// **'الرمز غير صحيح. جرب {code}'**
  String codeError(String code);

  /// No description provided for @confirmCode.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الرمز'**
  String get confirmCode;

  /// No description provided for @changePhone.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الرقم'**
  String get changePhone;

  /// No description provided for @addressTitle.
  ///
  /// In ar, this message translates to:
  /// **'عنوان التوصيل'**
  String get addressTitle;

  /// No description provided for @addressHeading.
  ///
  /// In ar, this message translates to:
  /// **'وين نوصل طلبك؟'**
  String get addressHeading;

  /// No description provided for @addressBody.
  ///
  /// In ar, this message translates to:
  /// **'نستخدم الحي عشان نلقى لك أقرب بقالة.'**
  String get addressBody;

  /// No description provided for @cityLabel.
  ///
  /// In ar, this message translates to:
  /// **'المدينة'**
  String get cityLabel;

  /// No description provided for @cityError.
  ///
  /// In ar, this message translates to:
  /// **'اختر المدينة'**
  String get cityError;

  /// No description provided for @districtLabel.
  ///
  /// In ar, this message translates to:
  /// **'الحي'**
  String get districtLabel;

  /// No description provided for @districtError.
  ///
  /// In ar, this message translates to:
  /// **'اختر الحي'**
  String get districtError;

  /// No description provided for @streetLabel.
  ///
  /// In ar, this message translates to:
  /// **'الشارع ورقم البيت'**
  String get streetLabel;

  /// No description provided for @streetError.
  ///
  /// In ar, this message translates to:
  /// **'اكتب الشارع ورقم البيت'**
  String get streetError;

  /// No description provided for @detailsLabel.
  ///
  /// In ar, this message translates to:
  /// **'وصف البيت (اختياري)'**
  String get detailsLabel;

  /// No description provided for @detailsHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: باب بني، مقابل المسجد'**
  String get detailsHint;

  /// No description provided for @saveAddress.
  ///
  /// In ar, this message translates to:
  /// **'حفظ العنوان'**
  String get saveAddress;

  /// No description provided for @addressSaved.
  ///
  /// In ar, this message translates to:
  /// **'انحفظ العنوان'**
  String get addressSaved;

  /// No description provided for @editAddress.
  ///
  /// In ar, this message translates to:
  /// **'تعديل العنوان'**
  String get editAddress;

  /// No description provided for @tabHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get tabHome;

  /// No description provided for @tabCategories.
  ///
  /// In ar, this message translates to:
  /// **'الأقسام'**
  String get tabCategories;

  /// No description provided for @tabCart.
  ///
  /// In ar, this message translates to:
  /// **'السلة'**
  String get tabCart;

  /// No description provided for @tabOrders.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get tabOrders;

  /// No description provided for @tabAccount.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get tabAccount;

  /// No description provided for @language.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get language;

  /// No description provided for @signOut.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get signOut;

  /// No description provided for @deliverTo.
  ///
  /// In ar, this message translates to:
  /// **'التوصيل إلى {area}'**
  String deliverTo(String area);

  /// No description provided for @search.
  ///
  /// In ar, this message translates to:
  /// **'البحث'**
  String get search;

  /// No description provided for @searchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن منتج'**
  String get searchHint;

  /// No description provided for @clearSearch.
  ///
  /// In ar, this message translates to:
  /// **'مسح البحث'**
  String get clearSearch;

  /// No description provided for @noResultsTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما لقينا \"{query}\"'**
  String noResultsTitle(String query);

  /// No description provided for @noResultsBody.
  ///
  /// In ar, this message translates to:
  /// **'جرب كلمة أقصر أو اسم القسم، مثل خضار.'**
  String get noResultsBody;

  /// No description provided for @todayOffers.
  ///
  /// In ar, this message translates to:
  /// **'عروض اليوم'**
  String get todayOffers;

  /// No description provided for @homeEssentials.
  ///
  /// In ar, this message translates to:
  /// **'أساسيات البيت'**
  String get homeEssentials;

  /// No description provided for @allCategories.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get allCategories;

  /// No description provided for @price.
  ///
  /// In ar, this message translates to:
  /// **'{amount} ر.س'**
  String price(String amount);

  /// No description provided for @oldPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر قبل العرض {price}'**
  String oldPrice(String price);

  /// No description provided for @discount.
  ///
  /// In ar, this message translates to:
  /// **'خصم {percent}%'**
  String discount(int percent);

  /// No description provided for @unitPrice.
  ///
  /// In ar, this message translates to:
  /// **'{unit} بـ {price}'**
  String unitPrice(String unit, String price);

  /// No description provided for @addOne.
  ///
  /// In ar, this message translates to:
  /// **'أضف {name}'**
  String addOne(String name);

  /// No description provided for @removeOne.
  ///
  /// In ar, this message translates to:
  /// **'أنقص {name}'**
  String removeOne(String name);

  /// No description provided for @cartEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'سلتك فاضية'**
  String get cartEmptyTitle;

  /// No description provided for @cartEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'أضف أغراضك وتلقاها هنا، حتى لو قفلت التطبيق.'**
  String get cartEmptyBody;

  /// No description provided for @browseProducts.
  ///
  /// In ar, this message translates to:
  /// **'تصفح المنتجات'**
  String get browseProducts;

  /// No description provided for @productsTotal.
  ///
  /// In ar, this message translates to:
  /// **'مجموع المنتجات'**
  String get productsTotal;

  /// No description provided for @deliveryFeeLater.
  ///
  /// In ar, this message translates to:
  /// **'رسوم التوصيل تظهر لك قبل تأكيد الطلب.'**
  String get deliveryFeeLater;

  /// No description provided for @checkout.
  ///
  /// In ar, this message translates to:
  /// **'إتمام الطلب'**
  String get checkout;

  /// No description provided for @checkoutTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الطلب'**
  String get checkoutTitle;

  /// No description provided for @nearestGrocery.
  ///
  /// In ar, this message translates to:
  /// **'أقرب بقالة فيها كل أغراضك'**
  String get nearestGrocery;

  /// No description provided for @distanceMeters.
  ///
  /// In ar, this message translates to:
  /// **'{meters} م'**
  String distanceMeters(int meters);

  /// No description provided for @distanceKilometers.
  ///
  /// In ar, this message translates to:
  /// **'{kilometers} كم'**
  String distanceKilometers(String kilometers);

  /// No description provided for @distanceAway.
  ///
  /// In ar, this message translates to:
  /// **'تبعد عنك {distance}'**
  String distanceAway(String distance);

  /// No description provided for @change.
  ///
  /// In ar, this message translates to:
  /// **'تغيير'**
  String get change;

  /// No description provided for @paymentLabel.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الدفع'**
  String get paymentLabel;

  /// No description provided for @cashOnDelivery.
  ///
  /// In ar, this message translates to:
  /// **'نقداً عند الاستلام'**
  String get cashOnDelivery;

  /// No description provided for @invoiceLabel.
  ///
  /// In ar, this message translates to:
  /// **'الفاتورة'**
  String get invoiceLabel;

  /// No description provided for @deliveryFee.
  ///
  /// In ar, this message translates to:
  /// **'رسوم التوصيل'**
  String get deliveryFee;

  /// No description provided for @finalTotal.
  ///
  /// In ar, this message translates to:
  /// **'المجموع النهائي'**
  String get finalTotal;

  /// No description provided for @confirmOrder.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الطلب'**
  String get confirmOrder;

  /// No description provided for @noGroceryTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما فيه بقالة توصل لحيك'**
  String get noGroceryTitle;

  /// No description provided for @noGroceryBody.
  ///
  /// In ar, this message translates to:
  /// **'جرب عنوان ثاني وبنبحث لك من جديد.'**
  String get noGroceryBody;

  /// No description provided for @missingTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما فيه بقالة وحدة فيها كل أغراضك'**
  String get missingTitle;

  /// No description provided for @missingBody.
  ///
  /// In ar, this message translates to:
  /// **'أنسب لك {grocery}، وينقصها:'**
  String missingBody(String grocery);

  /// No description provided for @removeMissing.
  ///
  /// In ar, this message translates to:
  /// **'احذف الناقص وكمل'**
  String get removeMissing;

  /// No description provided for @editCart.
  ///
  /// In ar, this message translates to:
  /// **'تعديل السلة'**
  String get editCart;

  /// No description provided for @statusReceived.
  ///
  /// In ar, this message translates to:
  /// **'استلمنا طلبك'**
  String get statusReceived;

  /// No description provided for @statusPreparing.
  ///
  /// In ar, this message translates to:
  /// **'البقالة تجهز طلبك'**
  String get statusPreparing;

  /// No description provided for @statusOnTheWay.
  ///
  /// In ar, this message translates to:
  /// **'طلبك في الطريق'**
  String get statusOnTheWay;

  /// No description provided for @statusDelivered.
  ///
  /// In ar, this message translates to:
  /// **'وصل طلبك'**
  String get statusDelivered;

  /// No description provided for @statusCancelled.
  ///
  /// In ar, this message translates to:
  /// **'الطلب ملغي'**
  String get statusCancelled;

  /// No description provided for @orderNumber.
  ///
  /// In ar, this message translates to:
  /// **'طلب رقم {number}'**
  String orderNumber(int number);

  /// No description provided for @dateAndTime.
  ///
  /// In ar, this message translates to:
  /// **'{date}، {time}'**
  String dateAndTime(String date, String time);

  /// No description provided for @orderSummary.
  ///
  /// In ar, this message translates to:
  /// **'عدد القطع {count}، المجموع {total}'**
  String orderSummary(int count, String total);

  /// No description provided for @lineQuantity.
  ///
  /// In ar, this message translates to:
  /// **'{quantity} × {name}'**
  String lineQuantity(int quantity, String name);

  /// No description provided for @groceryLabel.
  ///
  /// In ar, this message translates to:
  /// **'البقالة'**
  String get groceryLabel;

  /// No description provided for @simulationNote.
  ///
  /// In ar, this message translates to:
  /// **'نسخة تجريبية: الحالة تتقدم لحالها خلال دقيقة تقريباً.'**
  String get simulationNote;

  /// No description provided for @cancelOrder.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الطلب'**
  String get cancelOrder;

  /// No description provided for @cancelQuestion.
  ///
  /// In ar, this message translates to:
  /// **'تلغي الطلب؟'**
  String get cancelQuestion;

  /// No description provided for @cancelQuestionBody.
  ///
  /// In ar, this message translates to:
  /// **'بنوقف تجهيز الطلب، وما تدفع شيء.'**
  String get cancelQuestionBody;

  /// No description provided for @keepOrder.
  ///
  /// In ar, this message translates to:
  /// **'لا، خله'**
  String get keepOrder;

  /// No description provided for @confirmCancel.
  ///
  /// In ar, this message translates to:
  /// **'نعم، ألغه'**
  String get confirmCancel;

  /// No description provided for @cancelTooLate.
  ///
  /// In ar, this message translates to:
  /// **'طلبك طلع من البقالة، وما عاد ينفع إلغاؤه.'**
  String get cancelTooLate;

  /// No description provided for @cancelledBody.
  ///
  /// In ar, this message translates to:
  /// **'وقفنا تجهيز الطلب، وما عليك أي مبلغ.'**
  String get cancelledBody;

  /// No description provided for @ordersEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما عندك طلبات'**
  String get ordersEmptyTitle;

  /// No description provided for @ordersEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'أول ما تطلب، تتابع طلبك من هنا.'**
  String get ordersEmptyBody;

  /// No description provided for @orderNotFoundTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما لقينا الطلب'**
  String get orderNotFoundTitle;

  /// No description provided for @orderNotFoundBody.
  ///
  /// In ar, this message translates to:
  /// **'ارجع لطلباتي واختره من القائمة.'**
  String get orderNotFoundBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
