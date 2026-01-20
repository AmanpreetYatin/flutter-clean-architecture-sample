import 'package:demo_application/exports.dart';

class AppRouter {
  static late GoRouter router;

  static void push(String routeName, {Object? extra}) {
    router.push(routeName, extra: extra);
  }

  static void go(String routeName, {Object? extra}) {
    router.go(routeName, extra: extra);
  }

  static void pop() {
    router.pop();
  }
}
