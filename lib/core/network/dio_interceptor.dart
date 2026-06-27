import 'package:dio/dio.dart';
import '../storage/secure_storage_service.dart';
import '../utils/logger_service.dart';

class DioInterceptor extends Interceptor {
  final SecureStorageService storage;

  DioInterceptor(this.storage);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await storage.getToken();

    if (token != null && token.isNotEmpty) {
      options.headers["Authorization"] = "Bearer $token";
    }

    LoggerService.info(
      "➡️ ${options.method} ${options.uri}",
    );

    LoggerService.debug(options.data);

    super.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    LoggerService.info(
      "✅ ${response.statusCode} ${response.requestOptions.path}",
    );

    LoggerService.debug(response.data);

    super.onResponse(response, handler);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) {
    LoggerService.error(err.message);

    LoggerService.error(err.response?.data);

    if (err.response?.statusCode == 401) {
      LoggerService.warning("Session expired.");
    }

    super.onError(err, handler);
  }
}