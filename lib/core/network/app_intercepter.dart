import 'package:demo_application/exports.dart';


class AppInterceptor extends Interceptor {

  AppInterceptor();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {

     handler.next(options);
  }



  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    AppLog.printConsole("❌ DioError: ${err.message}");
    if (err.response != null) {
      AppLog.printConsole("Status Code: ${err.response?.statusCode}");
      AppLog.printConsole("Response Data: ${err.response?.data}");
    }
    handler.next(err);
  }
}
