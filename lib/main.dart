import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:play_around/navigation/navigation_helper.dart';
import 'package:play_around/persistence/database.dart';

import 'my_app.dart';

void main() async {
  NavigationHelper.instance;
  WidgetsFlutterBinding.ensureInitialized();

  final persistedThemeSetting = await AdaptiveTheme.getThemeMode();
  final database = AppDatabase();

  runApp(MyApp(initialTheme: persistedThemeSetting, database: database));
}
