import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/demo/catalog.dart';
import '../../../l10n/l10n.dart';
import '../../../routing/app_router.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/product_card.dart';
import '../../core/widgets/shop_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListenableBuilder(
      listenable: _query,
      builder: (context, _) {
        final query = _query.text.trim();
        final results = searchProducts(query);
        return ShopPage(
          title: l10n.search,
          onBack: () => context.go(Routes.home),
          signBottom: TextField(
            controller: _query,
            autofocus: true,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: l10n.searchHint,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: query.isEmpty
                  ? null
                  : IconButton(
                      onPressed: _query.clear,
                      tooltip: l10n.clearSearch,
                      icon: const Icon(Icons.close),
                    ),
            ),
          ),
          child: results.isEmpty
              ? EmptyState(
                  icon: Icons.search_off,
                  title: l10n.noResultsTitle(query),
                  body: l10n.noResultsBody,
                )
              : ProductGrid(key: ValueKey(query), products: results),
        );
      },
    );
  }
}
