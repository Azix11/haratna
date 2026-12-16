import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/cart_repository.dart';
import '../../../l10n/l10n.dart';
import '../../../routing/app_router.dart';
import '../../core/labels.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/amount_row.dart';
import '../../core/widgets/bottom_bar.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/product_photo.dart';
import '../../core/widgets/quantity_control.dart';
import '../../core/widgets/shop_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cart = context.watch<CartRepository>();
    final lines = cart.lines;

    return ShopPage(
      title: l10n.tabCart,
      child: lines.isEmpty
          ? EmptyState(
              icon: Icons.shopping_basket_outlined,
              title: l10n.cartEmptyTitle,
              body: l10n.cartEmptyBody,
              action: FilledButton(
                onPressed: () => context.go(Routes.categories),
                child: Text(l10n.browseProducts),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: lines.length + 1,
                    separatorBuilder: (_, _) =>
                        const Divider(height: 25, color: AppColors.beige),
                    itemBuilder: (_, index) => index < lines.length
                        ? _CartLine(line: lines[index])
                        : Text(
                            l10n.deliveryFeeLater,
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(color: AppColors.greenMuted),
                          ),
                  ),
                ),
                BottomBar(
                  children: [
                    AmountRow(
                      label: l10n.productsTotal,
                      amount: l10n.money(cart.total),
                      isTotal: true,
                    ),
                    FilledButton(
                      onPressed: () => context.go(Routes.checkout),
                      child: Text(l10n.checkout),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}

class _CartLine extends StatelessWidget {
  const _CartLine({required this.line});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final (:product, :quantity) = line;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 84, child: ProductPhoto(product.id)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(product.name.of(l10n.localeName), style: text.bodyMedium),
              Text(
                l10n.unitPrice(
                  product.unit.of(l10n.localeName),
                  l10n.money(product.price),
                ),
                style: text.labelMedium?.copyWith(color: AppColors.greenMuted),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  children: [
                    QuantityControl(product: product),
                    Text(
                      l10n.money(product.price * quantity),
                      style: text.titleMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
