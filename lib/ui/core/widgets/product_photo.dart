import 'package:material_ui/material_ui.dart';

import '../../../domain/models/product.dart';
import '../theme/app_colors.dart';

/// صورة المنتج في إطار أبيض مربع.
class ProductPhoto extends StatelessWidget {
  const ProductPhoto(this.productId, {super.key});

  final String productId;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14);
    return AspectRatio(
      aspectRatio: 1,
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(color: AppColors.beige, width: 1.5),
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: ColoredBox(
            color: AppColors.white,
            child: Image.asset(
              productImage(productId),
              fit: BoxFit.cover,
              cacheWidth: 500,
              excludeFromSemantics: true,
            ),
          ),
        ),
      ),
    );
  }
}
