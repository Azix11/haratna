import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// مظلة البقالة المخططة: العنصر المميز لهوية حارتنا.
class Awning extends StatelessWidget {
  const Awning({super.key, this.height = 22, this.stripeWidth = 26});

  final double height;

  /// العرض التقريبي للخط الواحد. يتعدل قليلاً ليملأ العرض بخطوط كاملة.
  final double stripeWidth;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size(double.infinity, height),
        painter: _AwningPainter(stripeWidth),
      ),
    );
  }
}

class _AwningPainter extends CustomPainter {
  const _AwningPainter(this.stripeWidth);

  final double stripeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    // عدد فردي حتى تبدأ المظلة وتنتهي بنفس اللون.
    final count = (size.width / stripeWidth / 2).floor() * 2 + 1;
    final width = size.width / count;
    final radius = Radius.circular(width / 2);

    for (var i = 0; i < count; i++) {
      final stripe = RRect.fromRectAndCorners(
        Rect.fromLTWH(i * width, 0, width, size.height),
        bottomLeft: radius,
        bottomRight: radius,
      );
      final color = i.isEven ? AppColors.clay : AppColors.beige;
      canvas.drawRRect(stripe, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_AwningPainter old) => old.stripeWidth != stripeWidth;
}
