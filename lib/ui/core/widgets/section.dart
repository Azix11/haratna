import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// عنوان صغير وتحته محتواه.
class Section extends StatelessWidget {
  const Section({super.key, required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: AppColors.greenMuted),
          ),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );
  }
}
