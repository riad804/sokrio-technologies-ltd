import 'package:dio/dio.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('[REQ] ${options.method} ${options.uri}');
    handler.next(options);
  }
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('[RES] ${response.statusCode} ${response.requestOptions.uri}');
    handler.next(response);
  }
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('[ERR] ${err.type} ${err.message}');
    handler.next(err);
  }
}

class RetryOnTimeoutInterceptor extends Interceptor {
  final Dio dio;
  final int maxRetries;

  RetryOnTimeoutInterceptor(this.dio, {this.maxRetries = 1});

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      final requestOptions = err.requestOptions;

      final retries = requestOptions.extra["retries"] ?? 0;
      if (retries < maxRetries) {
        requestOptions.extra["retries"] = retries + 1;
        try {
          final response = await dio.fetch(requestOptions);
          return handler.resolve(response);
        } catch (e) {
          return handler.next(err);
        }
      }
    }

    handler.next(err);
  }
}