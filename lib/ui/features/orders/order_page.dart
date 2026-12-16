import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/demo/catalog.dart';
import '../../../data/demo/groceries.dart';
import '../../../data/repositories/orders_repository.dart';
import '../../../domain/models/order.dart';
import '../../../l10n/l10n.dart';
import '../../../routing/app_router.dart';
import '../../core/labels.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/amount_row.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/section.dart';
import '../../core/widgets/shop_page.dart';
import 'live_status.dart';

/// تتبع الطلب وتفاصيله.
class OrderPage extends StatelessWidget {
  const OrderPage({super.key, required this.number});

  final int? number;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final order = context.watch<OrdersRepository>().find(number);

    return ShopPage(
      title: order == null ? l10n.tabOrders : l10n.orderNumber(order.number),
      onBack: () => context.go(Routes.orders),
      child: order == null
          ? EmptyState(
              icon: Icons.search_off,
              title: l10n.orderNotFoundTitle,
              body: l10n.orderNotFoundBody,
            )
          : LiveStatus(
              orders: [order],
              builder: (context, now) =>
                  _Details(order: order, status: order.statusAt(now)),
            ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({required this.order, required this.status});

  final Order order;
  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final grocery = findGrocery(order.groceryId);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Semantics(
          liveRegion: true,
          child: Text(l10n.orderStatus(status), style: text.headlineMedium),
        ),
        Text(
          dateTimeLabel(context, order.createdAt),
          style: text.bodyMedium?.copyWith(color: AppColors.greenMuted),
        ),
        const SizedBox(height: 16),
        if (status == OrderStatus.cancelled)
          Text(l10n.cancelledBody, style: text.bodyLarge)
        else
          _Timeline(current: status),
        if (status.isActive) ...[
          const SizedBox(height: 12),
          Text(
            l10n.simulationNote,
            style: text.labelMedium?.copyWith(color: AppColors.greenMuted),
          ),
        ],
        if (status.canCancel) ...[
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () => _cancel(context),
            child: Text(l10n.cancelOrder),
          ),
        ],
        const SizedBox(height: 28),
        if (grocery != null)
          Section(
            label: l10n.groceryLabel,
            child: Text(
              grocery.name.of(l10n.localeName),
              style: text.titleMedium,
            ),
          ),
        Section(
          label: l10n.addressTitle,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.area(order.address), style: text.titleMedium),
              Text(order.address.street, style: text.bodyMedium),
            ],
          ),
        ),
        Section(
          label: l10n.paymentLabel,
          child: Text(l10n.cashOnDelivery, style: text.titleMedium),
        ),
        Section(
          label: l10n.invoiceLabel,
          child: Column(
            spacing: 4,
            children: [
              for (final line in order.lines)
                AmountRow(
                  label: l10n.lineQuantity(
                    line.quantity,
                    findProduct(line.productId)?.name.of(l10n.localeName) ??
                        line.productId,
                  ),
                  amount: l10n.money(line.total),
                ),
              AmountRow(
                label: l10n.deliveryFee,
                amount: l10n.money(order.deliveryFee),
              ),
              const Divider(color: AppColors.beige),
              AmountRow(
                label: l10n.finalTotal,
                amount: l10n.money(order.total),
                isTotal: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _cancel(BuildContext context) async {
    final l10n = context.l10n;
    final orders = context.read<OrdersRepository>();
    final messenger = ScaffoldMessenger.of(context);

    final isSure = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.cancelQuestion),
        content: Text(l10n.cancelQuestionBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.keepOrder),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: Text(l10n.confirmCancel),
          ),
        ],
      ),
    );
    if (isSure != true) return;

    // ممكن المندوب يطلع والنافذة مفتوحة.
    if (!orders.cancel(order.number)) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.cancelTooLate)));
    }
  }
}

/// مراحل الطلب: المنتهية بعلامة صح، والحالية ملونة.
class _Timeline extends StatelessWidget {
  const _Timeline({required this.current});

  final OrderStatus current;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final step in OrderStatus.steps) ...[
          if (step != OrderStatus.steps.first)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 20),
              child: SizedBox(
                width: 3,
                height: 18,
                child: ColoredBox(
                  color: step.index <= current.index
                      ? AppColors.green
                      : AppColors.beige,
                ),
              ),
            ),
          _TimelineStep(step: step, current: current),
        ],
      ],
    );
  }
}

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({required this.step, required this.current});

  final OrderStatus step;
  final OrderStatus current;

  static const _icons = {
    OrderStatus.received: Icons.receipt_long,
    OrderStatus.preparing: Icons.shopping_basket,
    OrderStatus.onTheWay: Icons.delivery_dining,
    OrderStatus.delivered: Icons.home,
  };

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final isCurrent = step == current;
    final isDone = step.index < current.index;

    return Semantics(
      selected: isCurrent,
      child: Row(
        spacing: 12,
        children: [
          CircleAvatar(
            radius: 21,
            backgroundColor: isCurrent
                ? AppColors.clay
                : isDone
                ? AppColors.green
                : AppColors.beige,
            child: Icon(
              isDone ? Icons.check : _icons[step],
              size: 22,
              color: isCurrent || isDone
                  ? AppColors.white
                  : AppColors.greenMuted,
            ),
          ),
          Expanded(
            child: Text(
              context.l10n.orderStatus(step),
              style: isCurrent
                  ? text.titleMedium
                  : text.bodyMedium?.copyWith(color: AppColors.greenMuted),
            ),
          ),
        ],
      ),
    );
  }
}
