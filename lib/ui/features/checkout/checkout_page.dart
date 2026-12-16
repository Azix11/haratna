import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/demo/catalog.dart';
import '../../../data/demo/groceries.dart';
import '../../../data/repositories/cart_repository.dart';
import '../../../data/repositories/orders_repository.dart';
import '../../../data/repositories/session_repository.dart';
import '../../../domain/models/delivery_address.dart';
import '../../../domain/models/grocery.dart';
import '../../../l10n/l10n.dart';
import '../../../routing/app_router.dart';
import '../../core/labels.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/amount_row.dart';
import '../../core/widgets/bottom_bar.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/section.dart';
import '../../core/widgets/shop_page.dart';

/// آخر خطوة قبل الطلب: البقالة والرسوم والمجموع واضحة قبل التأكيد.
class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cart = context.watch<CartRepository>();
    final address = context.watch<SessionRepository>().address;
    final match = address == null
        ? null
        : matchGrocery(address, cart.lines.map((line) => line.product.id));

    return ShopPage(
      title: l10n.checkoutTitle,
      onBack: () => context.go(Routes.cart),
      child: address == null || match == null
          ? EmptyState(
              icon: Icons.storefront_outlined,
              title: l10n.noGroceryTitle,
              body: l10n.noGroceryBody,
              action: FilledButton(
                onPressed: () => context.go(Routes.editAddressFromCheckout),
                child: Text(l10n.editAddress),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                    children: [
                      if (match.hasEverything)
                        _GrocerySection(match: match)
                      else
                        _MissingProducts(match: match),
                      _AddressSection(address: address),
                      Section(
                        label: l10n.paymentLabel,
                        child: Text(
                          l10n.cashOnDelivery,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      if (match.hasEverything)
                        Section(
                          label: l10n.invoiceLabel,
                          child: Column(
                            spacing: 4,
                            children: [
                              AmountRow(
                                label: l10n.productsTotal,
                                amount: l10n.money(cart.total),
                              ),
                              AmountRow(
                                label: l10n.deliveryFee,
                                amount: l10n.money(match.deliveryFee),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                if (match.hasEverything)
                  BottomBar(
                    children: [
                      AmountRow(
                        label: l10n.finalTotal,
                        amount: l10n.money(cart.total + match.deliveryFee),
                        isTotal: true,
                      ),
                      FilledButton(
                        onPressed: () => _confirm(context, address, match),
                        child: Text(l10n.confirmOrder),
                      ),
                    ],
                  ),
              ],
            ),
    );
  }

  void _confirm(
    BuildContext context,
    DeliveryAddress address,
    GroceryMatch match,
  ) {
    final cart = context.read<CartRepository>();
    // السلة تفضى مع أول ضغطة، فالضغطة الثانية ما تكرر الطلب.
    if (cart.isEmpty) return;

    final order = context.read<OrdersRepository>().place(
      address: address,
      match: match,
      lines: cart.lines,
    );
    cart.clear();
    context.go(Routes.order(order.number));
  }
}

class _GrocerySection extends StatelessWidget {
  const _GrocerySection({required this.match});

  final GroceryMatch match;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return Section(
      label: l10n.nearestGrocery,
      child: Row(
        spacing: 12,
        children: [
          const Icon(Icons.storefront, size: 40, color: AppColors.clay),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  match.grocery.name.of(l10n.localeName),
                  style: text.headlineSmall,
                ),
                Text(
                  l10n.distanceAway(l10n.distance(match.distance)),
                  style: text.bodyMedium?.copyWith(color: AppColors.greenMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AddressSection extends StatelessWidget {
  const _AddressSection({required this.address});

  final DeliveryAddress address;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return Section(
      label: l10n.addressTitle,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.area(address), style: text.titleMedium),
                Text(address.street, style: text.bodyMedium),
              ],
            ),
          ),
          TextButton(
            onPressed: () => context.go(Routes.editAddressFromCheckout),
            child: Text(l10n.change),
          ),
        ],
      ),
    );
  }
}

/// ما فيه بقالة وحدة فيها كل السلة: نوضح الناقص ونعطي حل.
class _MissingProducts extends StatelessWidget {
  const _MissingProducts({required this.match});

  final GroceryMatch match;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.missingTitle, style: text.headlineSmall),
          const SizedBox(height: 4),
          Text(
            l10n.missingBody(match.grocery.name.of(l10n.localeName)),
            style: text.bodyLarge,
          ),
          const SizedBox(height: 8),
          for (final id in match.missing)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                spacing: 8,
                children: [
                  const Icon(
                    Icons.remove_shopping_cart_outlined,
                    size: 20,
                    color: AppColors.error,
                  ),
                  Expanded(
                    child: Text(
                      findProduct(id)!.name.of(l10n.localeName),
                      style: text.titleMedium,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () =>
                context.read<CartRepository>().removeAll(match.missing),
            child: Text(l10n.removeMissing),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => context.go(Routes.cart),
            child: Text(l10n.editCart),
          ),
        ],
      ),
    );
  }
}
