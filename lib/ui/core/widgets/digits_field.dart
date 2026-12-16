import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/saudi_phone.dart';

/// حقل أرقام: يقبل الأرقام العربية ويحولها، ويعرضها من اليسار لليمين.
class DigitsField extends StatelessWidget {
  const DigitsField({
    super.key,
    required this.controller,
    required this.label,
    required this.length,
    this.errorText,
    this.autofillHint,
    this.style,
    this.textAlign,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String label;
  final int length;
  final String? errorText;
  final String? autofillHint;
  final TextStyle? style;
  final TextAlign? textAlign;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return TextField(
      controller: controller,
      autofocus: true,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      textDirection: TextDirection.ltr,
      textAlign: textAlign ?? (isRtl ? TextAlign.right : TextAlign.left),
      style: style ?? Theme.of(context).textTheme.titleLarge,
      autofillHints: autofillHint == null ? null : [autofillHint!],
      inputFormatters: [
        TextInputFormatter.withFunction(
          (_, value) => value.copyWith(text: toLatinDigits(value.text)),
        ),
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(length),
      ],
      decoration: InputDecoration(labelText: label, errorText: errorText),
      onChanged: onChanged,
      onSubmitted: (_) => onSubmitted?.call(),
    );
  }
}
