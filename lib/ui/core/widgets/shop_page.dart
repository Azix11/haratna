import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'awning.dart';

/// هيكل موحد للشاشات: لوحة المحل الخضراء، تحتها المظلة، ثم المحتوى.
class ShopPage extends StatelessWidget {
  const ShopPage({
    super.key,
    required this.title,
    required this.child,
    this.onBack,
    this.signBottom,
  });

  final String title;
  final Widget child;

  /// يظهر زر الرجوع فقط إذا انعطت له وظيفة.
  final VoidCallback? onBack;

  /// محتوى إضافي داخل اللوحة الخضراء تحت العنوان، مثل البحث.
  final Widget? signBottom;

  @override
  Widget build(BuildContext context) {
    final onBack = this.onBack;
    final signBottom = this.signBottom;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ColoredBox(
            color: AppColors.green,
            child: SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      onBack == null ? 20 : 8,
                      6,
                      20,
                      4,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 48),
                      child: Row(
                        children: [
                          if (onBack != null)
                            BackButton(
                              color: AppColors.white,
                              onPressed: onBack,
                            ),
                          Expanded(
                            child: Semantics(
                              header: true,
                              child: Text(
                                title,
                                style: Theme.of(context).textTheme.headlineSmall
                                    ?.copyWith(color: AppColors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (signBottom != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: signBottom,
                    ),
                ],
              ),
            ),
          ),
          const Awning(),
          Expanded(child: child),
        ],
      ),
    );
  }
}
