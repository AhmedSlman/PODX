import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:podx_flutter/core/Router/app_router.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:podx_flutter/core/localization/l10n/app_localizations.dart';
import 'package:podx_flutter/core/config/flavor_config.dart';
import 'package:podx_flutter/core/theme/theme_manager.dart';

class PODX extends StatelessWidget {
  const PODX({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppThemeManager.instance.themeNotifier,
      builder: (context, themeMode, child) {
        return MaterialApp.router(
          title: FlavorConfig.instance.appTitle,
          debugShowCheckedModeBanner: false,
          theme: AppThemeManager.lightTheme,
          darkTheme: AppThemeManager.darkTheme,
          themeMode: themeMode,
          routerConfig: AppRouter.router,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('ar'),
          builder: (context, child) {
            child = BotToastInit()(context, child);
            child = FlutterSmartDialog.init()(context, child);
            return child;
          },
        );
      },
    );
  }
}
