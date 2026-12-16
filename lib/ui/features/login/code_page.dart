import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/session_repository.dart';
import '../../../l10n/l10n.dart';
import '../../../routing/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/digits_field.dart';
import '../../core/widgets/form_layout.dart';
import '../../core/widgets/shop_page.dart';

class CodePage extends StatefulWidget {
  const CodePage({super.key});

  @override
  State<CodePage> createState() => _CodePageState();
}

class _CodePageState extends State<CodePage> {
  static const _length = SessionRepository.demoCode.length;

  final _code = TextEditingController();
  // يُحفظ هنا لأن الجلسة تمسحه بعد نجاح التحقق، قبل اختفاء الشاشة.
  late final _phone = context.read<SessionRepository>().pendingPhone ?? '';
  bool _showError = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  /// عند النجاح ينقل الراوتر الزبون تلقائياً للخطوة التالية.
  Future<void> _submit() async {
    final ok = await context.read<SessionRepository>().verifyCode(_code.text);
    if (!ok && mounted) setState(() => _showError = true);
  }

  void _onChanged(String value) {
    if (_showError) setState(() => _showError = false);
    if (value.length == _length) _submit();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    void changePhone() => context.go(Routes.login);

    return ShopPage(
      title: l10n.codeTitle,
      onBack: changePhone,
      child: FormLayout(
        heading: l10n.codeHeading,
        body: Wrap(
          spacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              _phone,
              textDirection: TextDirection.ltr,
              style: text.titleLarge,
            ),
            TextButton(onPressed: changePhone, child: Text(l10n.changePhone)),
          ],
        ),
        fields: [
          DigitsField(
            controller: _code,
            label: l10n.codeLabel,
            length: _length,
            autofillHint: AutofillHints.oneTimeCode,
            style: text.headlineMedium?.copyWith(letterSpacing: 20),
            textAlign: TextAlign.center,
            errorText: _showError
                ? l10n.codeError(SessionRepository.demoCode)
                : null,
            onChanged: _onChanged,
            onSubmitted: _submit,
          ),
          const SizedBox(height: 20),
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.mint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                l10n.codeDemoHint(SessionRepository.demoCode),
                style: text.bodyMedium,
              ),
            ),
          ),
        ],
        action: FilledButton(onPressed: _submit, child: Text(l10n.confirmCode)),
      ),
    );
  }
}
