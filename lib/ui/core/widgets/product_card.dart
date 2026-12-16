import 'package:material_ui/material_ui.dart';

import '../../../domain/models/product.dart';
import '../../../l10n/l10n.dart';
import '../labels.dart';
import '../theme/app_colors.dart';
import 'product_photo.dart';
import 'quantity_control.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final discount = product.discountPercent;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ProductPhoto(product.id),
            if (discount != null)
              PositionedDirectional(
                top: 8,
                start: 8,
                child: _DiscountTag(percent: discount),
              ),
            PositionedDirectional(
              bottom: 6,
              end: 6,
              child: QuantityControl(product: product),
            ),
          ],
        ),
        const SizedBox(height: 8),
        PriceText(product: product),
        Text(
          product.name.of(l10n.localeName),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: text.bodyMedium?.copyWith(height: 1.4),
        ),
        Text(
          product.unit.of(l10n.localeName),
          style: text.labelMedium?.copyWith(color: AppColors.greenMuted),
        ),
      ],
    );
  }
}

/// السعر، وجنبه السعر القديم مشطوب إذا عليه عرض.
class PriceText extends StatelessWidget {
  const PriceText({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final oldPrice = product.oldPrice;

    return Wrap(
      spacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          l10n.money(product.price),
          style: text.titleMedium?.copyWith(
            color: oldPrice == null ? AppColors.green : AppColors.error,
          ),
        ),
        if (oldPrice != null)
          Text(
            l10n.money(oldPrice),
            semanticsLabel: l10n.oldPrice(l10n.money(oldPrice)),
            style: text.labelMedium?.copyWith(
              color: AppColors.greenMuted,
              decoration: TextDecoration.lineThrough,
            ),
          ),
      ],
    );
  }
}

class _DiscountTag extends StatelessWidget {
  const _DiscountTag({required this.percent});

  final int percent;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(
          context.l10n.discount(percent),
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: AppColors.white),
        ),
      ),
    );
  }
}

/// شبكة من عمودين. ارتفاع كل صف حسب محتواه، فما ينقص النص إذا كبر الخط.
class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key, required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: (products.length / 2).ceil(),
      separatorBuilder: (_, _) => const SizedBox(height: 20),
      itemBuilder: (context, row) {
        final first = row * 2;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: ProductCard(product: products[first])),
            const SizedBox(width: 12),
            Expanded(
              child: first + 1 < products.length
                  ? ProductCard(product: products[first + 1])
                  : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}
