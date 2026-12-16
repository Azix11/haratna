import 'package:material_ui/material_ui.dart';

/// وصف ومبلغه في طرف السطر، وينزل المبلغ سطر إذا ضاق المكان.
class AmountRow extends StatelessWidget {
  const AmountRow({
    super.key,
    required this.label,
    required this.amount,
    this.isTotal = false,
  });

  final String label;
  final String amount;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          Text(label, style: isTotal ? text.titleMedium : text.bodyMedium),
          Text(amount, style: isTotal ? text.titleLarge : text.bodyMedium),
        ],
      ),
    );
  }
}
