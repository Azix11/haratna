import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/repositories/cart_repository.dart';
import '../data/repositories/session_repository.dart';
import '../domain/models/product.dart';
import '../l10n/l10n.dart';
import '../ui/features/account/account_page.dart';
import '../ui/features/address/address_page.dart';
import '../ui/features/cart/cart_page.dart';
import '../ui/features/checkout/checkout_page.dart';
import '../ui/features/customer/customer_shell.dart';
import '../ui/features/login/code_page.dart';
import '../ui/features/login/phone_page.dart';
import '../ui/features/orders/order_page.dart';
import '../ui/features/orders/orders_page.dart';
import '../ui/features/shop/categories_page.dart';
import '../ui/features/shop/home_page.dart';
import '../ui/features/shop/search_page.dart';
import '../ui/features/welcome/welcome_page.dart';

abstract final class Routes {
  // قبل الدخول
  static const welcome = '/welcome';
  static const login = '/login';
  static const verify = '/login/verify';
  static const newAddress = '/new-address';

  // بعد الدخول
  static const home = '/home';
  static const search = '/home/search';
  static const categories = '/categories';
  static const cart = '/cart';
  static const orders = '/orders';
  static const account = '/account';
  static const checkout = '/checkout';
  static const editAddress = '/address';
  static const editAddressFromHome = '$editAddress?from=home';
  static const editAddressFromCheckout = '$editAddress?from=checkout';

  static String order(int number) => '$orders/$number';

  static String category(ProductCategory? category) =>
      category == null ? categories : '$categories?category=${category.name}';
}

GoRouter createRouter(SessionRepository session, CartRepository cart) {
  return GoRouter(
    initialLocation: Routes.welcome,
    refreshListenable: session,
    redirect: (context, state) => _redirect(session, state.uri.path),
    routes: [
      GoRoute(path: '/', redirect: (_, _) => Routes.welcome),
      GoRoute(
        path: Routes.welcome,
        builder: (context, state) => const WelcomePage(),
      ),
      GoRoute(
        path: Routes.login,
        builder: (context, state) => const PhonePage(),
        routes: [
          GoRoute(
            path: 'verify',
            builder: (context, state) => const CodePage(),
          ),
        ],
      ),
      GoRoute(
        path: Routes.newAddress,
        builder: (context, state) => const AddressPage(),
      ),
      GoRoute(
        path: Routes.editAddress,
        builder: (context, state) => _EditAddressPage(
          returnTo: switch (state.uri.queryParameters['from']) {
            'home' => Routes.home,
            'checkout' => Routes.checkout,
            _ => Routes.account,
          },
        ),
      ),
      GoRoute(
        path: Routes.checkout,
        redirect: (_, _) => cart.isEmpty ? Routes.cart : null,
        builder: (context, state) => const CheckoutPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => CustomerShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.home,
                builder: (context, state) => const HomePage(),
                routes: [
                  GoRoute(
                    path: 'search',
                    builder: (context, state) => const SearchPage(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.categories,
                builder: (context, state) => CategoriesPage(
                  selected: ProductCategory.tryParse(
                    state.uri.queryParameters['category'],
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.cart,
                builder: (context, state) => const CartPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.orders,
                builder: (context, state) => const OrdersPage(),
                routes: [
                  GoRoute(
                    path: ':number',
                    builder: (context, state) => OrderPage(
                      number: int.tryParse(state.pathParameters['number']!),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.account,
                builder: (context, state) => const AccountPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

/// يوجّه الزبون حسب مرحلته: دخول، ثم عنوان، ثم التطبيق.
String? _redirect(SessionRepository session, String path) {
  const beforeLogin = {Routes.welcome, Routes.login, Routes.verify};

  if (session.phone == null) {
    if (path == Routes.verify && session.pendingPhone == null) {
      return Routes.login;
    }
    return beforeLogin.contains(path) ? null : Routes.welcome;
  }
  if (session.address == null) {
    return path == Routes.newAddress ? null : Routes.newAddress;
  }
  final isDone =
      beforeLogin.contains(path) || path == Routes.newAddress || path == '/';
  return isDone ? Routes.home : null;
}

class _EditAddressPage extends StatelessWidget {
  const _EditAddressPage({required this.returnTo});

  final String returnTo;

  @override
  Widget build(BuildContext context) {
    return AddressPage(
      onBack: () => context.go(returnTo),
      onSaved: () {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.addressSaved)));
        context.go(returnTo);
      },
    );
  }
}
