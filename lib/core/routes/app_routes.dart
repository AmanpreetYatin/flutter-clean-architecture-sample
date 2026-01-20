import 'package:demo_application/exports.dart';


final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

  final  GoRouter  appRouter =
    GoRouter(
      navigatorKey: rootNavigatorKey,
    initialLocation: RouteNames.dashboard,
    routes: [
      GoRoute(
        path: RouteNames.dashboard,
        builder: (context, state) => const BottomNavPage(),
      ),
      GoRoute(
        path: RouteNames.home,
        builder: (context, state) => const HomeView(),
      ),
    ],
  );


