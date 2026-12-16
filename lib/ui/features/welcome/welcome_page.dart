import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/l10n.dart';
import '../../../routing/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/awning.dart';
import '../../core/widgets/language_switch.dart';

/// واجهة المحل: أول شاشة يشوفها المستخدم.
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // المحتوى يتمرر على الجوالات الصغيرة، والأزرار تبقى ظاهرة دائماً.
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                ColoredBox(
                  color: AppColors.green,
                  child: SafeArea(
                    bottom: false,
                    child: SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.32,
                      child: Center(
                        child: Text(
                          l10n.appName,
                          style: text.displayMedium?.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const Awning(height: 64, stripeWidth: 44),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(l10n.welcomeTitle, style: text.headlineMedium),
                      const SizedBox(height: 8),
                      Text(l10n.welcomeBody, style: text.bodyLarge),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Align(child: LanguageSwitch()),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () => context.go(Routes.login),
                    child: Text(l10n.start),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
