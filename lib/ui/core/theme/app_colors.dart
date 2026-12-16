import 'package:flutter/painting.dart';

/// ألوان حارتنا، مأخوذة من تصميم Figma المعتمد.
abstract final class AppColors {
  static const green = Color(0xFF285C46);
  static const clay = Color(0xFFB96644);
  static const beige = Color(0xFFF4ECD9);
  static const mint = Color(0xFFE1F1E7);
  static const paper = Color(0xFFFCFBF7);
  static const white = Color(0xFFFFFFFF);

  /// رسائل الخطأ: درجة أغمق من الطوبي حتى تكون مقروءة.
  static const error = Color(0xFF9A3B1E);

  /// نص ثانوي: أخضر مخفف يبقى مقروءاً على الخلفيات الفاتحة.
  static const greenMuted = Color(0xFF55705F);
}
