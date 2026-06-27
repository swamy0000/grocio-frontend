class AppConfig {
  AppConfig._();

  // Change this for your environment
  static const String baseUrl = "http://localhost:8089/api";

  static const bool enableLogs = true;

  static const Duration connectTimeout = Duration(seconds: 30);

  static const Duration receiveTimeout = Duration(seconds: 30);
}