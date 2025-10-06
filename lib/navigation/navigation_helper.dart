import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../my_app.dart';
import 'bottom_navigation_page.dart';

class NavigationHelper {
  static final NavigationHelper _instance = NavigationHelper._internal();

  static NavigationHelper get instance => _instance;

  static late final GoRouter router;

  static final GlobalKey<NavigatorState> parentNavigatorKey = GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> homeTabNavigatorKey = GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> discoverNavigatorKey = GlobalKey<NavigatorState>();

  // static final GlobalKey<NavigatorState> settingsTabNavigatorKey = GlobalKey<NavigatorState>();

  BuildContext get context => router.routerDelegate.navigatorKey.currentContext!;

  GoRouterDelegate get routerDelegate => router.routerDelegate;

  GoRouteInformationParser get routeInformationParser => router.routeInformationParser;

  // static const String signUpPath = '/signUp';
  // static const String signInPath = '/signIn';
  static const String detailPath = '/detail';

  // static const String rootDetailPath = '/rootDetail';

  static const String homePath = '/home';

  // static const String settingsPath = '/settings';
  // static const String searchPath = '/search';

  factory NavigationHelper() {
    return _instance;
  }

  static Page getPage({required Widget child, required GoRouterState state}) {
    return MaterialPage(key: state.pageKey, child: child);
  }

  NavigationHelper._internal() {
    final routes = [
      StatefulShellRoute.indexedStack(
        parentNavigatorKey: parentNavigatorKey,
        branches: [
          // Branch 1: Home
          StatefulShellBranch(
            navigatorKey: homeTabNavigatorKey,
            routes: [
              GoRoute(
                path: '/home',
                // builder: (context, state) => MyHomePage(title: 'Flutter Demo Home Page'),
                pageBuilder: (context, state) => getPage(
                  child: Scaffold(
                    appBar: AppBar(title: const Text('Home Screen')),
                    body: Center(
                      child: DetailButton(
                        id: '222',
                        onTap: () => context.goNamed('homeDetails', pathParameters: {'id': '222'}),
                      ),
                    ),
                  ),
                  state: state,
                ),
                routes: [
                  ...buildDetailRoutes('home'),
                  GoRoute(
                    path: 'detail',
                    pageBuilder: (context, state) => getPage(
                      child: Scaffold(appBar: AppBar(title: const Text('Details Screen'))),
                      state: state,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Branch 2: Discover
          StatefulShellBranch(
            navigatorKey: discoverNavigatorKey,
            routes: [
              GoRoute(
                path: '/discover',
                pageBuilder: (context, state) => getPage(
                  child: Scaffold(
                    appBar: AppBar(title: const Text('Discover Screen')),
                    body: Center(
                      child: DetailButton(
                        id: '444',
                        onTap: () => context.goNamed('discoverDetails', pathParameters: {'id': '444'}),
                      ),
                    ),
                  ),
                  state: state,
                ),
                routes: [
                  ...buildDetailRoutes('discover'),
                  GoRoute(
                    path: 'deep',
                    pageBuilder: (context, state) => getPage(
                      child: Scaffold(appBar: AppBar(title: const Text('Discover deep Screen'))),
                      state: state,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // ...Other branches
        ],
        pageBuilder: (BuildContext context, GoRouterState state, StatefulNavigationShell navigationShell) {
          return getPage(
            child: BottomNavigationPage(child: navigationShell),
            state: state,
          );
        },
      ),
    ];

    router = GoRouter(navigatorKey: parentNavigatorKey, initialLocation: homePath, routes: routes);
  }
}

List<GoRoute> buildDetailRoutes(String branchName) => [
  GoRoute(
    name: '${branchName}Details',
    path: 'details/:id',
    pageBuilder: (context, state) => NavigationHelper.getPage(
      child: Scaffold(appBar: AppBar(title: const Text('Shared Details Screen for'))), // TODO print ID
      state: state,
    ),
  ),
];
