abstract class Failure {
  final String message;

  Failure(this.message);

  @override
  String toString() => message;
}

class NetworkFailure extends Failure {
  NetworkFailure([String message = 'Network error occurred']) : super(message);
}

class ServerFailure extends Failure {
  final int? statusCode;

  ServerFailure(String message, {this.statusCode}) : super(message);
}

class CacheFailure extends Failure {
  CacheFailure([String message = 'Cache error occurred']) : super(message);
}

class ValidationFailure extends Failure {
  ValidationFailure([String message = 'Validation failed']) : super(message);
}

class AuthenticationFailure extends Failure {
  AuthenticationFailure([String message = 'Authentication failed'])
    : super(message);
}

class AuthorizationFailure extends Failure {
  AuthorizationFailure([String message = 'Unauthorized access'])
    : super(message);
}

class NotFoundFailure extends Failure {
  NotFoundFailure([String message = 'Resource not found']) : super(message);
}

class UnknownFailure extends Failure {
  UnknownFailure([String message = 'An unknown error occurred'])
    : super(message);
}
