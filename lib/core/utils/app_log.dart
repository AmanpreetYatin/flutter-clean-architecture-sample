import 'package:demo_application/exports.dart';
import 'dart:developer';

class AppLog {
  static void logE(String message) {
    if (kDebugMode) {
      log(message);
    }
  }


  static void stackTrace(StackTrace s) {
    if (kDebugMode) {
      print(s);
    }
  }

  static void printConsole(dynamic message) {
    if (kDebugMode) {
      print(message);
    }
  }
}
