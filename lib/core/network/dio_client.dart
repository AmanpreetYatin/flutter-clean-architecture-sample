import 'package:demo_application/exports.dart';


class DioClient {
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;
  DioClient._internal();

  late final Dio dio;

  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.BASE_URL,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {"Content-Type": "application/json"},
      ),
    );
    dio.interceptors.add(AppInterceptor());
    dio.interceptors.add(LogInterceptor(responseBody: true));

    return dio;
  }
}
/**
 * no internet check intercepter
 *      dio.interceptors.add(
    InterceptorsWrapper(
    onRequest: (options, handler) async {
    final isConnected = await NetworkUtils.instance.isConnected();
    if (!isConnected) {
    AppLog.printConsole("is con ${isConnected}");
    return handler.reject(
    DioException(
    requestOptions: options,
    error: "No internet connection",
    type: DioExceptionType.connectionError,
    ),
    );
    }
    return handler.next(options);
    },
    ),
    );
 */