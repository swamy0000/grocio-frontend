import 'package:dio/dio.dart';

import 'api_client.dart';

class DioProvider {
  DioProvider._();

  static final Dio dio = ApiClient().dio;
}