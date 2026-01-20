import 'package:demo_application/exports.dart';

class NetworkUtils {
  // Singleton pattern (optional)
  NetworkUtils._privateConstructor();
  static final NetworkUtils instance = NetworkUtils._privateConstructor();

  final Connectivity _connectivity = Connectivity();

  /// Check current internet connection
  Future<bool> isConnected() async {
    final result = await _connectivity.checkConnectivity();

    if (result.contains(ConnectivityResult.none))
      {

        return false;
      }
    return true;
  }

  /// Listen to connectivity changes
  Stream<List<ConnectivityResult>> get connectivityStream => _connectivity.onConnectivityChanged;

  /// Helper method to check if online
  Future<void> ensureConnected() async {
    if (!await isConnected()) {
      throw Exception("No internet connection");
    }
  }
}
