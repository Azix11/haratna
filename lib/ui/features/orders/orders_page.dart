import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/demo/groceries.dart';
import '../../../data/repositories/orders_repository.dart';
import '../../../domain/models/order.dart';
import '../../../l10n/l10n.dart';
import '../../../routing/app_router.dart';
import '../../core/labels.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/product_photo.dart';
import '../../core/widgets/shop_page.dart';
import 'live_status.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final orders = context.watch<OrdersRepository>().orders;

    return ShopPage(
      title: l10n.tabOrders,
      child: orders.isEmpty
          ? EmptyState(
              icon: Icons.receipt_long_outlined,
              title: l10n.ordersEmptyTitle,
              body: l10n.ordersEmptyBody,
              action: FilledButton(
                onPressed: () => context.go(Routes.categories),
                child: Text(l10n.browseProducts),
              ),
            )
          : LiveStatus(
              orders: orders,
              builder: (context, now) => ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: orders.length,
                separatorBuilder: (_, _) =>
                    const Divider(height: 1, color: AppColors.beige),
                itemBuilder: (_, index) => _OrderTile(
                  order: orders[index],
                  status: orders[index].statusAt(now),
                ),
              ),
            ),
    );
  }
}

class _OrderTile extends StatelessWidget {
  const _OrderTile({required this.order, required this.status});

  final Order order;
  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final muted = text.labelMedium?.copyWith(color: AppColors.greenMuted);
    final grocery = findGrocery(order.groceryId);

    return InkWell(
      onTap: () => context.go(Routes.order(order.number)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          spacing: 12,
          children: [
            SizedBox(
              width: 68,
              child: ProductPhoto(order.lines.first.productId),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.orderStatus(status),
                    style: text.titleMedium?.copyWith(
                      color: status.isActive ? AppColors.error : null,
                    ),
                  ),
                  if (grocery != null)
                    Text(
                      grocery.name.of(l10n.localeName),
                      style: text.bodyMedium,
                    ),
                  Text(
                    l10n.orderSummary(order.itemCount, l10n.money(order.total)),
                    style: muted,
                  ),
                  Text(dateTimeLabel(context, order.createdAt), style: muted),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.greenMuted),
          ],
        ),
      ),
    );
  }
}
