import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/settings_repository.dart';
import '../theme/app_colors.dart';

class LanguageSwitch extends StatelessWidget {
  const LanguageSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsRepository>();
    return SegmentedButton<String>(
      showSelectedIcon: false,
      style: SegmentedButton.styleFrom(
        foregroundColor: AppColors.green,
        backgroundColor: AppColors.white,
        selectedForegroundColor: AppColors.white,
        selectedBackgroundColor: AppColors.green,
        minimumSize: const Size(88, 48),
        textStyle: Theme.of(context).textTheme.titleMedium,
      ),
      // أسماء اللغات تُكتب بلغتها دائماً، لذلك لا تُترجم.
      segments: const [
        ButtonSegment(
          value: 'ar',
          label: Text('العربية', maxLines: 1, softWrap: false),
        ),
        ButtonSegment(
          value: 'en',
          label: Text('English', maxLines: 1, softWrap: false),
        ),
      ],
      selected: {settings.locale.languageCode},
      onSelectionChanged: (value) => settings.setLocale(Locale(value.single)),
    );
  }
}
