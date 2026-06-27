import 'package:dio/dio.dart';

import '../storage/secure_storage_service.dart';
import 'api_constants.dart';
import 'dio_interceptor.dart';

class ApiClient {
  late final Dio dio;

  ApiClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,

        connectTimeout: const Duration(seconds: 30),

        receiveTimeout: const Duration(seconds: 30),

        sendTimeout: const Duration(seconds: 30),

        contentType: "application/json",

        responseType: ResponseType.json,

        headers: {
          "Accept": "application/json",
        },
      ),
    );

    dio.interceptors.add(
      DioInterceptor(
        SecureStorageService.instance,
      ),
    );
  }
}