import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'data/repositories/cart_repository.dart';
import 'data/repositories/orders_repository.dart';
import 'data/repositories/session_repository.dart';
import 'data/repositories/settings_repository.dart';
import 'l10n/l10n.dart';
import 'routing/app_router.dart';
import 'ui/core/theme/app_theme.dart';
import 'ui/core/widgets/phone_frame.dart';

class HaratnaApp extends StatefulWidget {
  const HaratnaApp({
    super.key,
    required this.settings,
    required this.session,
    required this.cart,
    required this.orders,
  });

  final SettingsRepository settings;
  final SessionRepository session;
  final CartRepository cart;
  final OrdersRepository orders;

  @override
  State<HaratnaApp> createState() => _HaratnaAppState();
}

class _HaratnaAppState extends State<HaratnaApp> {
  late final _router = createRouter(widget.session, widget.cart);
  late final _theme = AppTheme.light();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: widget.settings),
        ChangeNotifierProvider.value(value: widget.session),
        ChangeNotifierProvider.value(value: widget.cart),
        ChangeNotifierProvider.value(value: widget.orders),
      ],
      child: Consumer<SettingsRepository>(
        builder: (context, settings, _) => MaterialApp.router(
          onGenerateTitle: (context) => context.l10n.appName,
          debugShowCheckedModeBanner: false,
          theme: _theme,
          scrollBehavior: const _DragScrollBehavior(),
          locale: settings.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          routerConfig: _router,
          // كل الشاشات فوقها لوحة خضراء، فالساعة والبطارية بيضاء.
          builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.light.copyWith(
              statusBarColor: Colors.transparent,
              systemNavigationBarColor: Colors.transparent,
              systemNavigationBarIconBrightness: Brightness.dark,
            ),
            child: PhoneFrame(child: child!),
          ),
        ),
      ),
    );
  }
}

/// يسمح بسحب القوائم بالماوس، حتى تتحرك الصفوف الأفقية على الكمبيوتر.
class _DragScrollBehavior extends MaterialScrollBehavior {
  const _DragScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => PointerDeviceKind.values.toSet();
}
