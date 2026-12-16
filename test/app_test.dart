import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:haratna/app.dart';
import 'package:haratna/data/repositories/cart_repository.dart';
import 'package:haratna/data/repositories/orders_repository.dart';
import 'package:haratna/data/repositories/session_repository.dart';
import 'package:haratna/data/repositories/settings_repository.dart';
import 'package:haratna/domain/saudi_phone.dart';
import 'package:haratna/routing/app_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// زبون مسجل دخوله وعنده عنوان.
const signedIn = {
  'phone': '0501234567',
  'address': '{"cityId":"buraydah","districtId":"rayyan","street":"شارع 10","details":""}',
};

Future<SessionRepository> pumpApp(
  WidgetTester tester, {
  Map<String, Object> saved = const {},
  Size size = const Size(390, 844),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues(saved);
  final prefs = await SharedPreferences.getInstance();
  final session = SessionRepository(prefs);
  await tester.pumpWidget(
    HaratnaApp(
      settings: SettingsRepository(prefs),
      session: session,
      cart: CartRepository(prefs),
      orders: OrdersRepository(prefs),
    ),
  );
  await tester.pumpAndSettle();
  return session;
}

TextDirection directionOf(WidgetTester tester) =>
    Directionality.of(tester.element(find.byType(Scaffold).first));

GoRouter routerOf(WidgetTester tester) =>
    GoRouter.of(tester.element(find.byType(Scaffold).first));

String pathOf(WidgetTester tester) => routerOf(tester).state.uri.path;

Future<void> tapText(WidgetTester tester, String text) async {
  await tester.tap(find.text(text).last);
  await tester.pumpAndSettle();
}

Future<void> choose(WidgetTester tester, String label, String option) async {
  await tester.tap(find.widgetWithText(DropdownButtonFormField<String>, label));
  await tester.pumpAndSettle();
  await tapText(tester, option);
}

void main() {
  group('رقم الجوال', () {
    test('يقبل 10 أرقام تبدأ بـ 05 فقط', () {
      expect(isSaudiMobile('0501234567'), isTrue);
      expect(isSaudiMobile('0401234567'), isFalse);
      expect(isSaudiMobile('050123456'), isFalse);
      expect(isSaudiMobile('05012345678'), isFalse);
    });

    test('يحول الأرقام العربية', () {
      expect(toLatinDigits('٠٥٠١٢٣٤٥٦٧'), '0501234567');
    });
  });

  testWidgets('يبدأ بالعربي ومن اليمين لليسار', (tester) async {
    await pumpApp(tester);
    expect(find.text('حارتنا'), findsOneWidget);
    expect(directionOf(tester), TextDirection.rtl);
  });

  testWidgets('تغيير اللغة يقلب الاتجاه وينحفظ', (tester) async {
    await pumpApp(tester);
    await tapText(tester, 'English');

    expect(find.text('Get started'), findsOneWidget);
    expect(directionOf(tester), TextDirection.ltr);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('locale'), 'en');
  });

  testWidgets('رحلة الدخول كاملة لين الرئيسية، وتنحفظ', (tester) async {
    final session = await pumpApp(tester);
    await tapText(tester, 'ابدأ الآن');

    await tester.enterText(find.byType(TextField), '0401');
    await tapText(tester, 'إرسال الرمز');
    expect(find.text('الرقم لازم يكون 10 أرقام ويبدأ بـ 05'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '٠٥٠١٢٣٤٥٦٧');
    await tapText(tester, 'إرسال الرمز');
    expect(pathOf(tester), Routes.verify);
    expect(find.text('0501234567'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '9999');
    await tester.pumpAndSettle();
    expect(find.textContaining('الرمز غير صحيح'), findsOneWidget);
    expect(session.phone, isNull);

    await tester.enterText(find.byType(TextField), '1234');
    await tester.pumpAndSettle();
    expect(pathOf(tester), Routes.newAddress);

    await tapText(tester, 'حفظ العنوان');
    expect(find.text('اختر المدينة'), findsOneWidget);
    expect(find.text('اكتب الشارع ورقم البيت'), findsOneWidget);

    await choose(tester, 'المدينة', 'بريدة');
    await choose(tester, 'الحي', 'الريان');
    await tester.enterText(find.byKey(const Key('address_street')), 'شارع 10');
    await tapText(tester, 'حفظ العنوان');
    expect(pathOf(tester), Routes.home);

    final reopened = SessionRepository(await SharedPreferences.getInstance());
    expect(reopened.phone, '0501234567');
    expect(reopened.address?.districtId, 'rayyan');
  });

  testWidgets('تعديل الرقم يرجع لشاشة الجوال بنفس الرقم', (tester) async {
    await pumpApp(tester);
    await tapText(tester, 'ابدأ الآن');
    await tester.enterText(find.byType(TextField), '0501234567');
    await tapText(tester, 'إرسال الرمز');
    await tapText(tester, 'تعديل الرقم');
    expect(pathOf(tester), Routes.login);
    expect(find.text('0501234567'), findsOneWidget);
  });

  testWidgets('فتح قائمة الحي ما يظهر خطأ قبل الحفظ', (tester) async {
    await pumpApp(tester, saved: {'phone': '0501234567'});
    await choose(tester, 'المدينة', 'بريدة');
    await tester.tap(
      find.widgetWithText(DropdownButtonFormField<String>, 'الحي'),
    );
    await tester.pumpAndSettle();
    expect(find.text('اختر الحي'), findsNothing);
  });

  testWidgets('تغيير المدينة يصفّر الحي', (tester) async {
    final session = await pumpApp(tester, saved: signedIn);
    routerOf(tester).go(Routes.editAddress);
    await tester.pumpAndSettle();
    await choose(tester, 'المدينة', 'الرياض');
    await tapText(tester, 'حفظ العنوان');
    expect(find.text('اختر الحي'), findsOneWidget);
    expect(session.address?.cityId, 'buraydah');
  });

  testWidgets('تعديل العنوان من حسابي', (tester) async {
    final session = await pumpApp(tester, saved: signedIn);
    await tapText(tester, 'حسابي');
    expect(find.text('الريان، بريدة'), findsOneWidget);

    await tapText(tester, 'تعديل العنوان');
    await choose(tester, 'الحي', 'الصفراء');
    await tapText(tester, 'حفظ العنوان');
    expect(pathOf(tester), Routes.account);
    expect(session.address?.districtId, 'safra');
    expect(find.text('الصفراء، بريدة'), findsOneWidget);
  });

  testWidgets('التنقل بين التبويبات ثم الخروج يمسح البيانات', (tester) async {
    final session = await pumpApp(tester, saved: signedIn);
    expect(find.byType(NavigationDestination), findsNWidgets(5));

    const tabs = {
      'الأقسام': Routes.categories,
      'السلة': Routes.cart,
      'طلباتي': Routes.orders,
      'حسابي': Routes.account,
    };
    for (final MapEntry(key: label, value: path) in tabs.entries) {
      await tapText(tester, label);
      expect(pathOf(tester), path);
    }

    await tapText(tester, 'تسجيل الخروج');
    expect(pathOf(tester), Routes.welcome);
    expect(session.phone, isNull);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('address'), isNull);
  });

  testWidgets('ما تنفتح شاشات التطبيق قبل الدخول', (tester) async {
    await pumpApp(tester);
    routerOf(tester).go(Routes.cart);
    await tester.pumpAndSettle();
    expect(pathOf(tester), Routes.welcome);

    routerOf(tester).go(Routes.verify);
    await tester.pumpAndSettle();
    expect(pathOf(tester), Routes.login);
  });

  testWidgets('عنوان محفوظ تالف يطلب العنوان من جديد', (tester) async {
    await pumpApp(tester, saved: {'phone': '0501234567', 'address': '{x'});
    expect(pathOf(tester), Routes.newAddress);
  });

  testWidgets('الشاشات ما تنكسر على جوال صغير', (tester) async {
    const small = Size(320, 568);
    final session = await pumpApp(tester, size: small);
    expect(tester.takeException(), isNull);

    session.requestCode('0501234567');
    for (final path in [Routes.login, Routes.verify]) {
      routerOf(tester).go(path);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: path);
    }
    await session.verifyCode(SessionRepository.demoCode);
    await tester.pumpAndSettle();
    expect(pathOf(tester), Routes.newAddress);
    expect(tester.takeException(), isNull);
  });

  testWidgets('على الشاشة العريضة يبقى بعرض جوال', (tester) async {
    await pumpApp(tester, size: const Size(1280, 800));
    expect(tester.getSize(find.byType(Scaffold).first).width, 460);
  });
}
