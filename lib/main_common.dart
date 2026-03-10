import 'package:flutter/material.dart';
import 'package:podx_flutter/core/locator/service_locator.dart';
import 'package:podx_flutter/core/theme/theme_manager.dart';
import 'package:podx_flutter/src/app.dart';

Future<void> mainCommon() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppThemeManager.instance.initialize();
  await ServiceLocator.init();

  runApp(const PODX());
}
