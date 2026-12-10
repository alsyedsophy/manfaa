import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final Map<String, dynamic>? errors;

  const ApiException({required this.message, this.statusCode, this.errors});

  factory ApiException.fromDioException(DioException exception) {
    final response = exception.response;
    final data = response?.data;

    String message = 'Something went wrong';
    Map<String, dynamic>? errors;

    if (data is Map<String, dynamic>) {
      message = data['message']?.toString() ?? message;

      if (data['errors'] is Map) {
        errors = Map<String, dynamic>.from(data['errors']);
      }
    }

    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        message = 'Connection timed out';

      case DioExceptionType.connectionError:
        message = 'No internet connection';

      case DioExceptionType.badResponse:
        message = message;

      case DioExceptionType.cancel:
        message = 'Request was cancelled';

      case DioExceptionType.badCertificate:
        message = 'Invalid server certificate';

      case DioExceptionType.unknown:
        message = 'Unexpected error';
    }

    return ApiException(
      message: message,
      statusCode: response?.statusCode,
      errors: errors,
    );
  }

  @override
  String toString() => message;
}
