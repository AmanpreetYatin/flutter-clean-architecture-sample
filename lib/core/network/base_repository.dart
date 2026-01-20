import 'package:demo_application/exports.dart';
import 'package:retrofit/retrofit.dart';


class BaseRepository {
   late final apiSevice;
   late final authBox;
  final String errorNoInternet = "No internet";
  late final Dio dio;

  BaseRepository(dio,this.apiSevice);

  /// Safe call wrapper for API requests
  Future<ApiResponse<R>> safeApiCall<T, R>(
      Future<HttpResponse<T>> Function() apiCall, {
        R Function(T data)? mapper,
      }) async {
    try {
      final isConnected = await NetworkUtils.instance.isConnected();
      if(!isConnected){
        return ApiResponse.error("No internet connection!", statusCode: 503);
        }

      final response = await apiCall();

      final statusCode = response.response.statusCode ?? 500;

      if (statusCode >= 200 && statusCode < 300) {
        final body = response.data;
        print("API Response Body: $body");
        final mappedData =
        mapper != null ? mapper(body) : body as R;
        print("API Response Body mapper: $mappedData $statusCode");

        return ApiResponse.success(mappedData, statusCode: statusCode);
        }


      switch (statusCode) {
        case 401:
          return ApiResponse.error("Unauthorized. Please login again.", statusCode: statusCode);
        case 403:
          return ApiResponse.error("Forbidden. You don’t have permission.", statusCode: statusCode);
        case 404:
          return ApiResponse.error("Resource not found.", statusCode: statusCode);
        case 400:
          AppLog.printConsole("Bad Request");
          return ApiResponse.error("Bad Request.", statusCode: statusCode);
        case 500:
          return ApiResponse.error("Server error. Please try later.", statusCode: statusCode);
        default:
          return ApiResponse.error("Unexpected error [$statusCode]", statusCode: statusCode);
      }
    } on DioException catch (e) {
      AppLog.printConsole("Connection DioException ${e.error}");

      if (e.type == DioExceptionType.connectionTimeout) {
        return ApiResponse.error("Connection timeout", statusCode: 408);
      } else if (e.type == DioExceptionType.receiveTimeout) {
        return ApiResponse.error("Receive timeout", statusCode: 408);
      } else if (e.type == DioExceptionType.badResponse) {
        String message = "Bad response from server";
        if (e.type == DioExceptionType.badResponse && e.response != null) {
          final responseBody = e.response!.data;
          if (responseBody != null && responseBody is Map<String, dynamic>) {
            message = responseBody['errors']?.toString() ??
                responseBody['message']?.toString() ??
                message;
          }
        }
        return ApiResponse.error(message, statusCode: 400);
      }else if (e.type == DioExceptionType.connectionError) {
        return ApiResponse.error("No internet connection!", statusCode: 503);
      }
      return ApiResponse.error("Network error: ${e.message}", statusCode: 0);
    } catch (e) {
      AppLog.printConsole("Unexpected error from api: $e");
      return ApiResponse.error("Unexpected error: $e", statusCode: 500);
    }
  }
}

class DioErrorLogger extends ParseErrorLogger {

  @override
  void logError(Object error, StackTrace stackTrace, RequestOptions options) {
    AppLog.printConsole("-----------*** Error Log ***-----------");
    AppLog.printConsole("error:");
    AppLog.printConsole(error);
    AppLog.stackTrace(stackTrace);
    AppLog.printConsole(options.toString());
    AppLog.printConsole("-----------*** Error End ***-----------");
  }


  // @override
  // void logError(Object error, StackTrace stackTrace, RequestOptions options, Response response) {
  //   AppLog.printConsole("-----------*** Error Log ***-----------");
  //   AppLog.printConsole("error:");
  //   AppLog.printConsole(error);
  //   AppLog.stackTrace(stackTrace);
  //   AppLog.printConsole(options.toString());
  //   AppLog.printConsole("-----------*** Error End ***-----------");
  // }


}
