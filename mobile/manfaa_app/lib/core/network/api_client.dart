import 'package:dio/dio.dart';
import 'package:manfaa_app/core/network/api_interceptores.dart';
import 'package:manfaa_app/core/storage/token_storage.dart';

import 'api_endpoints.dart';

abstract final class ApiClient {
  static Dio create(TokenStorage tokenStorage) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,

        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),

        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },

        responseType: ResponseType.json,
      ),
    );

    dio.interceptors.add(ApiInterceptors(tokenStorage));

    return dio;
  }
}
