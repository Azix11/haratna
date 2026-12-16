import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/cart_repository.dart';
import '../../../domain/models/product.dart';
import '../../../l10n/l10n.dart';
import '../theme/app_colors.dart';

/// زر + للإضافة السريعة، ويتحول إلى − العدد + بعد الإضافة.
class QuantityControl extends StatelessWidget {
  const QuantityControl({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final name = product.name.of(l10n.localeName);
    final cart = context.read<CartRepository>();
    final quantity = context.select<CartRepository, int>(
      (cart) => cart.quantityOf(product.id),
    );
    final isFull = quantity >= CartRepository.maxQuantity;

    return Material(
      color: AppColors.clay,
      elevation: 2,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: AnimatedSize(
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        alignment: AlignmentDirectional.centerEnd,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (quantity > 0) ...[
              IconButton(
                key: Key('remove_${product.id}'),
                onPressed: () => cart.removeOne(product.id),
                tooltip: l10n.removeOne(name),
                color: AppColors.white,
                icon: Icon(quantity == 1 ? Icons.delete_outline : Icons.remove),
              ),
              ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 24),
                child: Text(
                  '$quantity',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: AppColors.white),
                ),
              ),
            ],
            IconButton(
              key: Key('add_${product.id}'),
              onPressed: isFull ? null : () => cart.add(product.id),
              tooltip: l10n.addOne(name),
              color: AppColors.white,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
