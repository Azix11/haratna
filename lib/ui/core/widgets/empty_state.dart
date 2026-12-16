import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// شاشة فاضية توضح السبب وتعطي خطوة تالية.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.action,
  });

  final IconData icon;
  final String title;
  final String body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Icon(icon, size: 56, color: AppColors.clay),
            const SizedBox(height: 12),
            Text(title, textAlign: TextAlign.center, style: text.headlineSmall),
            const SizedBox(height: 4),
            Text(body, textAlign: TextAlign.center, style: text.bodyLarge),
            if (action != null) ...[const SizedBox(height: 24), action!],
          ],
        ),
      ),
    );
  }
}
