import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/demo/catalog.dart';
import '../../../data/repositories/session_repository.dart';
import '../../../domain/models/product.dart';
import '../../../l10n/l10n.dart';
import '../../../routing/app_router.dart';
import '../../core/labels.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/product_card.dart';
import '../../core/widgets/product_photo.dart';
import '../../core/widgets/shop_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ShopPage(
      title: l10n.appName,
      signBottom: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [_DeliverTo(), SizedBox(height: 4), _SearchButton()],
      ),
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          _Heading(l10n.todayOffers),
          _ProductRow(products: offers),
          _Heading(l10n.tabCategories),
          const _CategoryGrid(),
          _Heading(l10n.homeEssentials),
          _ProductRow(products: essentials),
        ],
      ),
    );
  }
}

class _DeliverTo extends StatelessWidget {
  const _DeliverTo();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final address = context.watch<SessionRepository>().address;
    if (address == null) return const SizedBox.shrink();

    return TextButton(
      onPressed: () => context.go(Routes.editAddressFromHome),
      style: TextButton.styleFrom(
        foregroundColor: AppColors.white,
        textStyle: Theme.of(context).textTheme.bodyMedium,
        padding: const EdgeInsets.symmetric(horizontal: 4),
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on_outlined, size: 20),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              l10n.deliverTo(l10n.area(address)),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Icon(Icons.expand_more, size: 20),
        ],
      ),
    );
  }
}

/// شكله حقل بحث، ويفتح شاشة البحث.
class _SearchButton extends StatelessWidget {
  const _SearchButton();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go(Routes.search),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              const Icon(Icons.search, color: AppColors.greenMuted),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  context.l10n.searchHint,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: AppColors.greenMuted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Semantics(
        header: true,
        child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
      ),
    );
  }
}

class _ProductRow extends StatelessWidget {
  const _ProductRow({required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          for (final product in products)
            SizedBox(width: 152, child: ProductCard(product: product)),
        ],
      ),
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid();

  static const _gap = 10.0;

  @override
  Widget build(BuildContext context) {
    final language = context.l10n.localeName;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth < 320 ? 3 : 4;
          final width = (constraints.maxWidth - _gap * (columns - 1)) / columns;
          return Wrap(
            spacing: _gap,
            runSpacing: 14,
            children: [
              for (final category in ProductCategory.values)
                SizedBox(
                  width: width.floorToDouble(),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => context.go(Routes.category(category)),
                    child: Column(
                      children: [
                        ProductPhoto(category.coverId),
                        const SizedBox(height: 6),
                        Text(
                          category.title.of(language),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
