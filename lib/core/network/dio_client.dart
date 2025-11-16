import 'package:dio/dio.dart';
import 'interceptors.dart';

Dio buildDioClient() {
  final dio = Dio(BaseOptions(
    baseUrl: 'https://dummyjson.com/',
    connectTimeout: const Duration(seconds: 8),
    receiveTimeout: const Duration(seconds: 12),
    sendTimeout: const Duration(seconds: 12),
    headers: {'Accept': 'application/json'},
  ));
  dio.interceptors.addAll([
    LoggingInterceptor(),
    RetryOnTimeoutInterceptor(dio, maxRetries: 1),
  ]);
  return dio;
}