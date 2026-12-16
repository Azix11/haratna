import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/delivery_address.dart';

/// جلسة الزبون: رقم جواله وعنوانه، محفوظة على الجهاز.
///
/// الدخول في هذه النسخة تجريبي: ما نرسل رسالة فعلية، والرمز ثابت.
class SessionRepository extends ChangeNotifier {
  SessionRepository(this._prefs)
    : _phone = _prefs.getString(_phoneKey),
      _address = _readAddress(_prefs.getString(_addressKey));

  static const demoCode = '1234';

  static const _phoneKey = 'phone';
  static const _addressKey = 'address';

  final SharedPreferences _prefs;

  /// رقم كُتب في شاشة الدخول وينتظر التحقق. لا يُحفظ على الجهاز.
  String? _pendingPhone;
  String? get pendingPhone => _pendingPhone;

  /// `null` يعني أن الزبون لم يسجل دخوله.
  String? _phone;
  String? get phone => _phone;

  DeliveryAddress? _address;
  DeliveryAddress? get address => _address;

  void requestCode(String phone) {
    _pendingPhone = phone;
    notifyListeners();
  }

  /// يرجع `false` إذا الرمز غلط، ويبقى الزبون في شاشة الرمز.
  Future<bool> verifyCode(String code) async {
    final phone = _pendingPhone;
    if (phone == null || code != demoCode) return false;
    _phone = phone;
    _pendingPhone = null;
    notifyListeners();
    await _prefs.setString(_phoneKey, phone);
    return true;
  }

  Future<void> saveAddress(DeliveryAddress address) async {
    _address = address;
    notifyListeners();
    await _prefs.setString(_addressKey, jsonEncode(address.toJson()));
  }

  /// يمسح بيانات الزبون من الجهاز.
  Future<void> signOut() async {
    _phone = null;
    _address = null;
    _pendingPhone = null;
    notifyListeners();
    await _prefs.remove(_phoneKey);
    await _prefs.remove(_addressKey);
  }

  static DeliveryAddress? _readAddress(String? saved) {
    if (saved == null) return null;
    try {
      return DeliveryAddress.tryFromJson(jsonDecode(saved));
    } on FormatException {
      return null;
    }
  }
}
