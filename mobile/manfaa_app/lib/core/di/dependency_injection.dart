import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:manfaa_app/core/network/api_client.dart';
import 'package:manfaa_app/core/storage/token_storage.dart';

final GetIt getIt = GetIt.instance;

Future<void> init() async {
  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => FlutterSecureStorage(),
  );

  getIt.registerLazySingleton<TokenStorage>(
    () => TokenStorage(getIt<FlutterSecureStorage>()),
  );

  getIt.registerLazySingleton<Dio>(
    () => ApiClient.create(getIt<TokenStorage>()),
  );
}
