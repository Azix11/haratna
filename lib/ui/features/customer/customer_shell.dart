import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/cart_repository.dart';
import '../../../l10n/l10n.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/tab_shell.dart';

class CustomerShell extends StatelessWidget {
  const CustomerShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cartCount = context.select<CartRepository, int>(
      (cart) => cart.itemCount,
    );
    return TabShell(
      shell: shell,
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.home_outlined),
          selectedIcon: const Icon(Icons.home),
          label: l10n.tabHome,
        ),
        NavigationDestination(
          icon: const Icon(Icons.grid_view_outlined),
          selectedIcon: const Icon(Icons.grid_view_rounded),
          label: l10n.tabCategories,
        ),
        NavigationDestination(
          icon: _CartIcon(
            icon: Icons.shopping_basket_outlined,
            count: cartCount,
          ),
          selectedIcon: _CartIcon(
            icon: Icons.shopping_basket,
            count: cartCount,
          ),
          label: l10n.tabCart,
        ),
        NavigationDestination(
          icon: const Icon(Icons.receipt_long_outlined),
          selectedIcon: const Icon(Icons.receipt_long),
          label: l10n.tabOrders,
        ),
        NavigationDestination(
          icon: const Icon(Icons.person_outline),
          selectedIcon: const Icon(Icons.person),
          label: l10n.tabAccount,
        ),
      ],
    );
  }
}

class _CartIcon extends StatelessWidget {
  const _CartIcon({required this.icon, required this.count});

  final IconData icon;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Badge.count(
      count: count,
      isLabelVisible: count > 0,
      backgroundColor: AppColors.clay,
      textColor: AppColors.white,
      child: Icon(icon),
    );
  }
}
