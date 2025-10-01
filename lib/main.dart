import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:play_around/persistence/database.dart';
import 'package:play_around/presentation/home/pages/home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final persistedThemeSetting = await AdaptiveTheme.getThemeMode();
  final database = AppDatabase();

  runApp(MyApp(initialTheme: persistedThemeSetting, database: database));
  // runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  final AdaptiveThemeMode? initialTheme;
  final AppDatabase database;

  const MyApp({this.initialTheme, required this.database, super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveTheme(
      light: ThemeData.light(useMaterial3: true),
      dark: ThemeData.dark(useMaterial3: true),
      debugShowFloatingThemeButton: true,
      initial: initialTheme ?? AdaptiveThemeMode.system,
      builder: (theme, darkTheme) => MaterialApp(
        title: 'Flutter Demo',
        theme: theme,
        darkTheme: darkTheme,
        // theme: ThemeData(
        //   // This is the theme of your application.
        //   //
        //   // TRY THIS: Try running your application with "flutter run". You'll see
        //   // the application has a purple toolbar. Then, without quitting the app,
        //   // try changing the seedColor in the colorScheme below to Colors.green
        //   // and then invoke "hot reload" (save your changes or press the "hot
        //   // reload" button in a Flutter-supported IDE, or press "r" if you used
        //   // the command line to start the app).
        //   //
        //   // Notice that the counter didn't reset back to zero; the application
        //   // state is not lost during the reload. To reset the state, use hot
        //   // restart instead.
        //   //
        //   // This works for code too, not just values: Most code changes can be
        //   // tested with just a hot reload.
        //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        // ),
        home: MyHomePage(title: 'Flutter Demo Home Page', database: database),
      ),
    );
  }
}
