import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/cart_repository.dart';
import '../../../data/repositories/orders_repository.dart';
import '../../../data/repositories/session_repository.dart';
import '../../../l10n/l10n.dart';
import '../../../routing/app_router.dart';
import '../../core/labels.dart';
import '../../core/widgets/language_switch.dart';
import '../../core/widgets/section.dart';
import '../../core/widgets/shop_page.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final session = context.watch<SessionRepository>();

    return ShopPage(
      title: l10n.tabAccount,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Section(
            label: l10n.phoneLabel,
            child: Text(
              session.phone ?? '',
              textDirection: TextDirection.ltr,
              textAlign: Directionality.of(context) == TextDirection.rtl
                  ? TextAlign.right
                  : TextAlign.left,
              style: text.titleLarge,
            ),
          ),
          Section(label: l10n.addressTitle, child: const _AddressSummary()),
          Section(
            label: l10n.language,
            child: const Align(
              alignment: AlignmentDirectional.centerStart,
              child: LanguageSwitch(),
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () {
              context.read<CartRepository>().clear();
              context.read<OrdersRepository>().clear();
              session.signOut();
            },
            child: Text(l10n.signOut),
          ),
        ],
      ),
    );
  }
}

class _AddressSummary extends StatelessWidget {
  const _AddressSummary();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final address = context.watch<SessionRepository>().address;
    if (address == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.area(address), style: text.titleMedium),
        Text(address.street, style: text.bodyLarge),
        if (address.details.isNotEmpty)
          Text(address.details, style: text.bodyMedium),
        TextButton.icon(
          onPressed: () => context.go(Routes.editAddress),
          style: TextButton.styleFrom(padding: EdgeInsets.zero),
          icon: const Icon(Icons.edit_outlined, size: 20),
          label: Text(l10n.editAddress),
        ),
      ],
    );
  }
}
