import 'package:retrofit/dio.dart';
import 'package:demo_application/exports.dart';

/// A standard API call type that always wraps the response in BaseResponse<T>
typedef ApiCall<T> = Future<HttpResponse<ApiResponse<T>>>;
