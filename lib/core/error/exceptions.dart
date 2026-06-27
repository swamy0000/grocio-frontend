class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalException;

  AppException({required this.message, this.code, this.originalException});

  @override
  String toString() => 'AppException: $message';
}

class NetworkException extends AppException {
  NetworkException({
    String message = 'Network error occurred',
    String? code,
    dynamic originalException,
  }) : super(
         message: message,
         code: code ?? 'network_error',
         originalException: originalException,
       );
}

class ServerException extends AppException {
  final int? statusCode;

  ServerException({
    required String message,
    this.statusCode,
    String? code,
    dynamic originalException,
  }) : super(
         message: message,
         code: code ?? 'server_error',
         originalException: originalException,
       );
}

class CacheException extends AppException {
  CacheException({
    String message = 'Cache error occurred',
    String? code,
    dynamic originalException,
  }) : super(
         message: message,
         code: code ?? 'cache_error',
         originalException: originalException,
       );
}

class ValidationException extends AppException {
  ValidationException({
    String message = 'Validation failed',
    String? code,
    dynamic originalException,
  }) : super(
         message: message,
         code: code ?? 'validation_error',
         originalException: originalException,
       );
}

class AuthenticationException extends AppException {
  AuthenticationException({
    String message = 'Authentication failed',
    String? code,
    dynamic originalException,
  }) : super(
         message: message,
         code: code ?? 'auth_error',
         originalException: originalException,
       );
}

class AuthorizationException extends AppException {
  AuthorizationException({
    String message = 'Unauthorized access',
    String? code,
    dynamic originalException,
  }) : super(
         message: message,
         code: code ?? 'unauthorized',
         originalException: originalException,
       );
}

class NotFoundException extends AppException {
  NotFoundException({
    String message = 'Resource not found',
    String? code,
    dynamic originalException,
  }) : super(
         message: message,
         code: code ?? 'not_found',
         originalException: originalException,
       );
}
