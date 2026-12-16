import 'package:material_ui/material_ui.dart';

/// توزيع موحد لشاشات الإدخال: عنوان وحقول تتمرر، وزر ثابت تحت.
class FormLayout extends StatelessWidget {
  const FormLayout({
    super.key,
    required this.heading,
    required this.body,
    required this.fields,
    required this.action,
  });

  final String heading;
  final Widget body;
  final List<Widget> fields;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  heading,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 4),
                body,
                const SizedBox(height: 28),
                ...fields,
              ],
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            child: action,
          ),
        ),
      ],
    );
  }
}
