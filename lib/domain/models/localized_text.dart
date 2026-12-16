/// نص من بيانات التطبيق (حي، منتج...) باللغتين.
/// نصوص الواجهة نفسها مكانها ملفات lib/l10n.
class LocalizedText {
  const LocalizedText({required this.ar, required this.en});

  final String ar;
  final String en;

  String of(String languageCode) => languageCode == 'en' ? en : ar;
}
