class ApiResponse<T> {
  final bool success;
  final String? message;
  final int? statusCode;
  final T? data;


  ApiResponse({this.data, this.message, this.statusCode, this.success = false});

  ApiResponse.success(this.data, {this.statusCode})
      : success = true,
        message = null;

  ApiResponse.error(this.message, {this.statusCode})
      : success = false,
        data = null;

  factory ApiResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Map<String, dynamic>) fromJsonT,
      ) {
    return ApiResponse(
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      message: json['message'] as String?,
      success: json['success'] as bool? ?? false,
      statusCode: json['status'],
    );
  }
}