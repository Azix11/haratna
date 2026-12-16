/// يحول الأرقام العربية (٠-٩) إلى إنجليزية، ويترك الباقي كما هو.
String toLatinDigits(String input) {
  const arabicZero = 0x0660;
  return String.fromCharCodes(
    input.runes.map(
      (rune) => rune >= arabicZero && rune <= arabicZero + 9
          ? rune - arabicZero + 0x30
          : rune,
    ),
  );
}

/// رقم جوال سعودي: عشر خانات تبدأ بـ 05.
bool isSaudiMobile(String phone) => RegExp(r'^05[0-9]{8}$').hasMatch(phone);
