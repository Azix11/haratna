import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:haratna/data/demo/catalog.dart';
import 'package:haratna/data/repositories/cart_repository.dart';
import 'package:haratna/domain/models/product.dart';
import 'package:haratna/routing/app_router.dart';
import 'package:haratna/ui/core/widgets/product_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show pathOf, pumpApp, routerOf, signedIn, tapText;

Future<CartRepository> cartWith([Map<String, Object> saved = const {}]) async {
  SharedPreferences.setMockInitialValues(saved);
  return CartRepository(await SharedPreferences.getInstance());
}

List<String> idsFor(String query) =>
    searchProducts(query).map((product) => product.id).toList();

Future<void> go(WidgetTester tester, String path) async {
  routerOf(tester).go(path);
  await tester.pumpAndSettle();
}

Future<void> tapKey(WidgetTester tester, String key) async {
  await tester.tap(find.byKey(Key(key)));
  await tester.pumpAndSettle();
}

void main() {
  group('المنتجات', () {
    test('كل منتج له صورة ورقم مختلف، وكل قسم فيه منتجات', () {
      expect(catalog.map((p) => p.id).toSet(), hasLength(catalog.length));
      for (final product in catalog) {
        expect(
          File(productImage(product.id)).existsSync(),
          isTrue,
          reason: product.id,
        );
      }
      for (final category in ProductCategory.values) {
        expect(productsIn(category), isNotEmpty);
        expect(findProduct(category.coverId), isNotNull);
      }
    });

    test('العرض أرخص من السعر القديم', () {
      expect(offers, isNotEmpty);
      for (final product in offers) {
        expect(product.price, lessThan(product.oldPrice!));
      }
    });

    test('البحث يفهم اختلاف الكتابة واللغتين والقسم', () {
      expect(idsFor('احمر'), containsAll(['apple', 'red-onions']));
      expect(idsFor('فراوله'), ['strawberry']);
      expect(idsFor('MILK'), contains('milk'));
      expect(idsFor('nescafe'), ['nescafe-coffee']);
      expect(idsFor('خضار'), hasLength(productsIn(.vegetables).length));
      expect(idsFor('سيارة'), isEmpty);
    });
  });

  group('السلة', () {
    test('تحسب المجموع والعدد وتنحفظ', () async {
      final cart = await cartWith();
      await cart.add('milk');
      await cart.add('milk');
      await cart.add('banana');
      expect(cart.itemCount, 3);
      expect(cart.total, 600 * 2 + 750);

      final reopened = CartRepository(await SharedPreferences.getInstance());
      expect(reopened.quantityOf('milk'), 2);
      expect(reopened.total, cart.total);
    });

    test('إنقاص آخر حبة يحذف المنتج', () async {
      final cart = await cartWith({'cart': '{"milk":1}'});
      await cart.removeOne('milk');
      expect(cart.isEmpty, isTrue);
    });

    test('ما تتجاوز الحد الأعلى', () async {
      final cart = await cartWith({'cart': '{"milk":99}'});
      await cart.add('milk');
      expect(cart.quantityOf('milk'), 99);
    });

    test('تتجاهل المحفوظ التالف', () async {
      expect((await cartWith({'cart': '{x'})).isEmpty, isTrue);
      final cart = await cartWith({
        'cart': '{"milk":2,"gone":1,"banana":-3,"rice":"x"}',
      });
      expect(cart.itemCount, 2);
    });
  });

  testWidgets('الإضافة من الرئيسية تظهر في السلة والعداد', (tester) async {
    await pumpApp(tester, saved: signedIn);
    expect(find.text('التوصيل إلى الريان، بريدة'), findsOneWidget);

    await tapKey(tester, 'add_potatoes');
    await tapKey(tester, 'add_potatoes');
    expect(
      find.descendant(of: find.byType(Badge), matching: find.text('2')),
      findsOneWidget,
    );

    await tapText(tester, 'السلة');
    expect(find.text('7.90 ر.س'), findsNWidgets(2));
    await tester.tap(find.byKey(const Key('remove_potatoes')).hitTestable());
    await tester.pumpAndSettle();
    expect(find.text('7.90 ر.س'), findsNothing);
    await tester.tap(find.byKey(const Key('remove_potatoes')).hitTestable());
    await tester.pumpAndSettle();
    expect(find.text('سلتك فاضية'), findsOneWidget);

    await tapText(tester, 'تصفح المنتجات');
    expect(pathOf(tester), Routes.categories);
  });

  testWidgets('القسم من الرئيسية يفتح منتجاته فقط', (tester) async {
    await pumpApp(tester, saved: signedIn);
    await tester.ensureVisible(find.text('مخبوزات'));
    await tester.pumpAndSettle();
    await tapText(tester, 'مخبوزات');
    expect(pathOf(tester), Routes.categories);
    expect(find.byType(ProductCard), findsNWidgets(3));
    expect(find.text('كرواسون بالزبدة'), findsOneWidget);

    await tester.ensureVisible(find.text('لحوم وأسماك').last);
    await tester.pumpAndSettle();
    await tapText(tester, 'لحوم وأسماك');
    expect(find.text('شريحة سلمون'), findsOneWidget);
    expect(find.text('كرواسون بالزبدة'), findsNothing);
  });

  testWidgets('البحث ونتيجته الفاضية والرجوع', (tester) async {
    await pumpApp(tester, saved: signedIn);
    await tapText(tester, 'ابحث عن منتج');
    expect(pathOf(tester), Routes.search);

    await tester.enterText(find.byType(TextField), 'موز');
    await tester.pumpAndSettle();
    expect(find.byType(ProductCard), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'سيارة');
    await tester.pumpAndSettle();
    expect(find.text('ما لقينا "سيارة"'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(pathOf(tester), Routes.home);
  });

  testWidgets('تعديل العنوان من الرئيسية يرجع للرئيسية', (tester) async {
    await pumpApp(tester, saved: signedIn);
    await tapText(tester, 'التوصيل إلى الريان، بريدة');
    await tapText(tester, 'حفظ العنوان');
    expect(pathOf(tester), Routes.home);
  });

  testWidgets('تسجيل الخروج يفضي السلة', (tester) async {
    await pumpApp(tester, saved: {...signedIn, 'cart': '{"milk":2}'});
    await tapText(tester, 'حسابي');
    await tapText(tester, 'تسجيل الخروج');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('cart'), isNull);
  });

  for (final language in ['ar', 'en']) {
    testWidgets('شاشات التسوق على جوال صغير وخط كبير ($language)', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpApp(
        tester,
        size: const Size(320, 568),
        saved: {...signedIn, 'locale': language, 'cart': '{"ice-cream":99}'},
      );
      expect(tester.takeException(), isNull);
      for (final path in [Routes.categories, Routes.cart, Routes.search]) {
        await go(tester, path);
        expect(tester.takeException(), isNull, reason: path);
      }
    });
  }
}
