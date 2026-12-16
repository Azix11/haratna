import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/session_repository.dart';
import '../../../domain/saudi_phone.dart';
import '../../../l10n/l10n.dart';
import '../../../routing/app_router.dart';
import '../../core/widgets/digits_field.dart';
import '../../core/widgets/form_layout.dart';
import '../../core/widgets/shop_page.dart';

class PhonePage extends StatefulWidget {
  const PhonePage({super.key});

  @override
  State<PhonePage> createState() => _PhonePageState();
}

class _PhonePageState extends State<PhonePage> {
  late final _phone = TextEditingController(
    text: context.read<SessionRepository>().pendingPhone,
  );
  bool _showError = false;

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  void _submit() {
    if (!isSaudiMobile(_phone.text)) {
      setState(() => _showError = true);
      return;
    }
    context.read<SessionRepository>().requestCode(_phone.text);
    context.go(Routes.verify);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ShopPage(
      title: l10n.loginTitle,
      onBack: () => context.go(Routes.welcome),
      child: FormLayout(
        heading: l10n.loginHeading,
        body: Text(
          l10n.loginBody,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        fields: [
          DigitsField(
            controller: _phone,
            label: l10n.phoneLabel,
            length: 10,
            autofillHint: AutofillHints.telephoneNumberNational,
            errorText: _showError ? l10n.phoneError : null,
            onChanged: (_) {
              if (_showError) setState(() => _showError = false);
            },
            onSubmitted: _submit,
          ),
        ],
        action: FilledButton(onPressed: _submit, child: Text(l10n.sendCode)),
      ),
    );
  }
}
