import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'data/repositories/cart_repository.dart';
import 'data/repositories/orders_repository.dart';
import 'data/repositories/session_repository.dart';
import 'data/repositories/settings_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(
    HaratnaApp(
      settings: SettingsRepository(prefs),
      session: SessionRepository(prefs),
      cart: CartRepository(prefs),
      orders: OrdersRepository(prefs),
    ),
  );
}
