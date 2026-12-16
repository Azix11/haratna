import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:haratna/data/demo/catalog.dart';
import 'package:haratna/data/demo/groceries.dart';
import 'package:haratna/data/demo/service_areas.dart';
import 'package:haratna/data/repositories/cart_repository.dart';
import 'package:haratna/data/repositories/orders_repository.dart';
import 'package:haratna/domain/models/delivery_address.dart';
import 'package:haratna/domain/models/order.dart';
import 'package:haratna/routing/app_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart'
    show choose, pathOf, pumpApp, routerOf, signedIn, tapText;

const rayyan = DeliveryAddress(
  cityId: 'buraydah',
  districtId: 'rayyan',
  street: 'شارع 10',
);

Future<void> go(WidgetTester tester, String path) async {
  routerOf(tester).go(path);
  await tester.pumpAndSettle();
}

void main() {
  group('اختيار البقالة', () {
    test('الأقرب إذا فيها كل شيء', () {
      final match = matchGrocery(rayyan, ['milk', 'rice'])!;
      expect(match.grocery.id, 'nakhla');
      expect(match.hasEverything, isTrue);
      expect(match.deliveryFee, 500);
    });

    test('يتخطى الأقرب إذا ينقصها منتج', () {
      final match = matchGrocery(rayyan, ['milk', 'kiwi'])!;
      expect(match.grocery.id, 'sanabel');
      expect(match.hasEverything, isTrue);
      expect(match.deliveryFee, 800);
    });

    test('إذا ما فيه بقالة كاملة يوضح الناقص', () {
      final match = matchGrocery(rayyan, ['milk', 'mulberry', 'arabic-bread'])!;
      expect(match.hasEverything, isFalse);
      expect(match.grocery.id, 'nakhla');
      expect(match.missing, ['mulberry']);
    });

    test('كل حي له بقالة، وكل منتج متوفر في مدينته', () {
      for (final city in serviceAreas) {
        for (final district in city.districts) {
          for (final product in catalog) {
            final match = matchGrocery(
              DeliveryAddress(
                cityId: city.id,
                districtId: district.id,
                street: '',
              ),
              [product.id],
            );
            expect(
              match?.hasEverything,
              isTrue,
              reason: '${district.id} ${product.id}',
            );
          }
        }
      }
    });

    test('بيانات البقالات ما فيها أسماء غلط', () {
      final districts = {
        for (final city in serviceAreas)
          for (final district in city.districts) district.id,
      };
      for (final grocery in groceries) {
        expect(districts, containsAll(grocery.distances.keys));
        expect(grocery.unavailable.map(findProduct), everyElement(isNotNull));
      }
    });

    test('حي غير مخدوم', () {
      const unknown = DeliveryAddress(cityId: 'x', districtId: 'y', street: '');
      expect(matchGrocery(unknown, ['milk']), isNull);
    });
  });

  group('الطلبات', () {
    final start = DateTime(2026, 12, 16, 15);

    Future<OrdersRepository> placeOne() async {
      SharedPreferences.setMockInitialValues({'cart': '{"milk":2,"rice":1}'});
      final prefs = await SharedPreferences.getInstance();
      final orders = OrdersRepository(prefs);
      withClock(Clock.fixed(start), () {
        orders.place(
          address: rayyan,
          match: matchGrocery(rayyan, ['milk', 'rice'])!,
          lines: CartRepository(prefs).lines,
        );
      });
      return orders;
    }

    test('المجموع يشمل التوصيل، والطلب ينحفظ', () async {
      await placeOne();
      final reopened = OrdersRepository(await SharedPreferences.getInstance());
      final order = reopened.orders.single;
      expect(order.number, 1001);
      expect(order.createdAt, start);
      expect(order.productsTotal, 600 * 2 + 895);
      expect(order.total, order.productsTotal + 500);
    });

    test('الحالة تتقدم مع الوقت', () async {
      final order = (await placeOne()).orders.single;
      OrderStatus after(int seconds) =>
          order.statusAt(start.add(Duration(seconds: seconds)));
      expect(after(-5), OrderStatus.received);
      expect(after(0), OrderStatus.received);
      expect(after(15), OrderStatus.preparing);
      expect(after(40), OrderStatus.onTheWay);
      expect(after(70), OrderStatus.delivered);
      expect(order.untilNextStatus(start), const Duration(seconds: 15));
      expect(order.untilNextStatus(start.add(const Duration(days: 1))), isNull);
    });

    test('الإلغاء قبل خروج المندوب فقط', () async {
      final orders = await placeOne();
      withClock(Clock.fixed(start.add(const Duration(seconds: 40))), () {
        expect(orders.cancel(1001), isFalse);
      });
      withClock(Clock.fixed(start.add(const Duration(seconds: 39))), () {
        expect(orders.cancel(1001), isTrue);
      });
      expect(
        orders.orders.single.statusAt(start.add(const Duration(days: 1))),
        OrderStatus.cancelled,
      );
    });

    test('يتجاهل المحفوظ التالف', () async {
      SharedPreferences.setMockInitialValues({'orders': '[{"number":1}, 5]'});
      final prefs = await SharedPreferences.getInstance();
      expect(OrdersRepository(prefs).orders, isEmpty);
      await prefs.setString('orders', '{x');
      expect(OrdersRepository(prefs).orders, isEmpty);
    });
  });

  testWidgets('الطلب كامل من السلة لين يوصل', (tester) async {
    await pumpApp(tester, saved: {...signedIn, 'cart': '{"milk":2}'});
    await tapText(tester, 'السلة');
    await tapText(tester, 'إتمام الطلب');
    expect(pathOf(tester), Routes.checkout);
    expect(find.text('بقالة النخلة'), findsOneWidget);
    expect(find.text('تبعد عنك 450 م'), findsOneWidget);
    expect(find.text('5.00 ر.س'), findsOneWidget);
    expect(find.text('17.00 ر.س'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'تأكيد الطلب'));
    await tester.pumpAndSettle();
    expect(pathOf(tester), Routes.order(1001));
    expect(find.text('استلمنا طلبك'), findsNWidgets(2));
    expect(find.textContaining(RegExp('[٠-٩]')), findsNothing);

    await tester.pump(const Duration(seconds: 15));
    expect(find.text('البقالة تجهز طلبك'), findsNWidgets(2));
    await tester.pump(const Duration(seconds: 25));
    expect(find.text('طلبك في الطريق'), findsNWidgets(2));
    expect(find.text('إلغاء الطلب'), findsNothing);
    await tester.pump(const Duration(seconds: 30));
    expect(find.text('وصل طلبك'), findsNWidgets(2));

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(pathOf(tester), Routes.orders);
    expect(find.text('وصل طلبك'), findsOneWidget);

    await tapText(tester, 'السلة');
    expect(find.text('سلتك فاضية'), findsOneWidget);
  });

  testWidgets('إلغاء الطلب بعد التأكيد', (tester) async {
    await pumpApp(tester, saved: {...signedIn, 'cart': '{"milk":1}'});
    await go(tester, Routes.checkout);
    await tester.tap(find.widgetWithText(FilledButton, 'تأكيد الطلب'));
    await tester.pumpAndSettle();

    await tapText(tester, 'إلغاء الطلب');
    await tapText(tester, 'لا، خله');
    expect(find.text('الطلب ملغي'), findsNothing);

    await tapText(tester, 'إلغاء الطلب');
    await tapText(tester, 'نعم، ألغه');
    expect(find.text('الطلب ملغي'), findsOneWidget);
    expect(find.text('إلغاء الطلب'), findsNothing);
  });

  testWidgets('تأكيد الإلغاء بعد خروج المندوب يوضح السبب', (tester) async {
    await pumpApp(tester, saved: {...signedIn, 'cart': '{"milk":1}'});
    await go(tester, Routes.checkout);
    await tester.tap(find.widgetWithText(FilledButton, 'تأكيد الطلب'));
    await tester.pumpAndSettle();
    await tapText(tester, 'إلغاء الطلب');
    await tester.pump(const Duration(seconds: 45));
    await tapText(tester, 'نعم، ألغه');
    expect(
      find.text('طلبك طلع من البقالة، وما عاد ينفع إلغاؤه.'),
      findsOneWidget,
    );
    expect(find.text('الطلب ملغي'), findsNothing);
  });

  testWidgets('منتج غير متوفر: يحذفه ويكمل', (tester) async {
    await pumpApp(
      tester,
      saved: {...signedIn, 'cart': '{"mulberry":1,"arabic-bread":2}'},
    );
    await go(tester, Routes.checkout);
    expect(find.text('ما فيه بقالة وحدة فيها كل أغراضك'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'تأكيد الطلب'), findsNothing);

    await tapText(tester, 'احذف الناقص وكمل');
    expect(find.widgetWithText(FilledButton, 'تأكيد الطلب'), findsOneWidget);
    expect(find.text('12.00 ر.س'), findsOneWidget);
  });

  testWidgets('تغيير العنوان من التأكيد يغير البقالة', (tester) async {
    await pumpApp(tester, saved: {...signedIn, 'cart': '{"milk":1}'});
    await go(tester, Routes.checkout);
    await tapText(tester, 'تغيير');
    await choose(tester, 'الحي', 'الصفراء');
    await tapText(tester, 'حفظ العنوان');
    expect(pathOf(tester), Routes.checkout);
    expect(find.text('تموينات السنابل'), findsOneWidget);
  });

  testWidgets('التأكيد بسلة فاضية يرجع للسلة، والطلب المجهول له رسالة', (
    tester,
  ) async {
    await pumpApp(tester, saved: signedIn);
    await go(tester, Routes.checkout);
    expect(pathOf(tester), Routes.cart);
    await go(tester, '/orders/abc');
    expect(find.text('ما لقينا الطلب'), findsOneWidget);
    await go(tester, Routes.orders);
    expect(find.text('ما عندك طلبات'), findsOneWidget);
  });

  testWidgets('تسجيل الخروج يمسح الطلبات', (tester) async {
    await pumpApp(tester, saved: {...signedIn, 'cart': '{"milk":1}'});
    await go(tester, Routes.checkout);
    await tester.tap(find.widgetWithText(FilledButton, 'تأكيد الطلب'));
    await tester.pumpAndSettle();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('orders'), isNotNull);

    await tapText(tester, 'حسابي');
    await tapText(tester, 'تسجيل الخروج');
    expect(prefs.getString('orders'), isNull);
  });

  for (final language in ['ar', 'en']) {
    testWidgets('شاشات الطلب على جوال صغير وخط كبير ($language)', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpApp(
        tester,
        size: const Size(320, 568),
        saved: {
          ...signedIn,
          'locale': language,
          'cart': '{"mulberry":1,"arabic-bread":99}',
        },
      );
      await go(tester, Routes.checkout);
      expect(tester.takeException(), isNull, reason: 'ناقص');

      final context = tester.element(find.byType(Scaffold).first);
      await context.read<CartRepository>().removeAll(['mulberry']);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'تأكيد');

      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
      expect(pathOf(tester), Routes.order(1001));
      expect(tester.takeException(), isNull, reason: 'تتبع');

      await go(tester, Routes.orders);
      expect(tester.takeException(), isNull, reason: 'طلباتي');
    });
  }
}
