import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// على الشاشات العريضة (نسخة الويب) يعرض التطبيق بعرض جوال في المنتصف.
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});

  static const _maxWidth = 460.0;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final isWide = media.size.width > 600;

    // نفس الهيكل في الحالتين حتى لا تضيع حالة التطبيق عند تغيير حجم النافذة.
    return ColoredBox(
      color: AppColors.beige,
      child: Center(
        child: ClipRect(
          child: SizedBox(
            width: isWide ? _maxWidth : media.size.width,
            child: MediaQuery(
              data: isWide
                  ? media.copyWith(size: Size(_maxWidth, media.size.height))
                  : media,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
