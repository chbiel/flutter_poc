import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:play_around/navigation/navigation_helper.dart';
import 'package:play_around/persistence/database.dart';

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
      builder: (theme, darkTheme) => MaterialApp.router(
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
        routerConfig: NavigationHelper.router,
      ),
    );
  }
}

class DetailButton extends StatelessWidget {
  final String id;
  final VoidCallback onTap;

  const DetailButton({super.key, required this.id, required this.onTap});

  // ...

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onTap, child: Text('Go to details $id'));
    // return GestureDetector(
    //     onTap: onTap,
    //     child: ElevatedButton(onPressed: ,child: Text('Go to details $id'))
    // );
  }
}

// List<GoRoute> buildDetailRoutes(String branchName) => [
//   GoRoute(
//     name: '${branchName}Details',
//     path: 'details/:id',
//     builder: (context, state) =>
//         Scaffold(appBar: AppBar(title: const Text('Shared Details Screen for'))), // TODO print ID
//   ),
// ];
//
// final router = GoRouter(
//   routes: [
//     StatefulShellRoute.indexedStack(
//       builder: (context, state, navShell) => Scaffold(
//         body: navShell,
//         bottomNavigationBar: BottomNavBar(
//           currentIndex: index,
//           backgroundColor: Colors.blue,
//           onTap: (value) => setState(() {
//             index = value;
//             controller.animateToPage(index, duration: const Duration(milliseconds: 300), curve: Curves.ease);
//           }),
//           children: [
//             BottomNavBarItem(title: "Home", icon: Icons.home_outlined),
//             BottomNavBarItem(title: "Search", icon: Icons.search_rounded),
//             BottomNavBarItem(title: 'Chat', icon: Icons.chat_bubble_outline),
//             BottomNavBarItem(title: "Profile", icon: Icons.person_outline),
//           ],
//         ),
//       ),
//       branches: [
//         // Branch 1: Home
//         StatefulShellBranch(
//           routes: [
//             GoRoute(
//               path: '/',
//               // builder: (context, state) => MyHomePage(title: 'Flutter Demo Home Page'),
//               builder: (context, state) => Scaffold(
//                 appBar: AppBar(title: const Text('Home Screen')),
//                 body: Center(
//                   child: DetailButton(
//                     id: '222',
//                     onTap: () => context.goNamed('homeDetails', pathParameters: {'id': '222'}),
//                   ),
//                 ),
//               ),
//               routes: [
//                 ...buildDetailRoutes('home'),
//                 GoRoute(
//                   path: 'detail',
//                   builder: (context, state) => Scaffold(appBar: AppBar(title: const Text('Details Screen'))),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         // Branch 2: Discover
//         StatefulShellBranch(
//           routes: [
//             GoRoute(
//               path: '/discover',
//               builder: (context, state) => Scaffold(
//                 appBar: AppBar(title: const Text('Discover Screen')),
//                 body: Center(
//                   child: DetailButton(
//                     id: '444',
//                     onTap: () => context.goNamed('discoverDetails', pathParameters: {'id': '444'}),
//                   ),
//                 ),
//               ),
//               routes: [
//                 ...buildDetailRoutes('discover'),
//                 GoRoute(
//                   path: 'deep',
//                   builder: (context, state) => Scaffold(appBar: AppBar(title: const Text('Discover deep Screen'))),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         // ...Other branches
//       ],
//     ),
//   ],
// );
