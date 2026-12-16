import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/demo/catalog.dart';
import '../../../domain/models/product.dart';
import '../../../l10n/l10n.dart';
import '../../../routing/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/product_card.dart';
import '../../core/widgets/shop_page.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key, required this.selected});

  /// `null` يعني كل المنتجات.
  final ProductCategory? selected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ShopPage(
      title: l10n.tabCategories,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              spacing: 8,
              children: [
                for (final category in [null, ...ProductCategory.values])
                  _CategoryChip(
                    label:
                        category?.title.of(l10n.localeName) ??
                        l10n.allCategories,
                    isSelected: category == selected,
                    onSelected: () => context.go(Routes.category(category)),
                  ),
              ],
            ),
          ),
          Expanded(
            // المفتاح يرجع القائمة لأولها عند تغيير القسم.
            child: ProductGrid(
              key: ValueKey(selected),
              products: productsIn(selected),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatefulWidget {
  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  @override
  State<_CategoryChip> createState() => _CategoryChipState();
}

class _CategoryChipState extends State<_CategoryChip> {
  @override
  void initState() {
    super.initState();
    _showIfSelected();
  }

  @override
  void didUpdateWidget(_CategoryChip old) {
    super.didUpdateWidget(old);
    if (widget.isSelected && !old.isSelected) _showIfSelected();
  }

  /// يمرر الشريط حتى يظهر القسم المختار، مثلاً عند فتحه من الرئيسية.
  void _showIfSelected() {
    if (!widget.isSelected) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Scrollable.ensureVisible(context, alignment: 0.5);
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.isSelected ? AppColors.white : AppColors.green;
    return ChoiceChip(
      label: Text(widget.label),
      selected: widget.isSelected,
      onSelected: (_) => widget.onSelected(),
      showCheckmark: false,
      backgroundColor: AppColors.white,
      selectedColor: AppColors.green,
      side: const BorderSide(color: AppColors.green),
      labelStyle: Theme.of(context).textTheme.bodyMedium
          ?.copyWith(color: color),
    );
  }
}
