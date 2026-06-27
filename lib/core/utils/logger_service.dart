import 'package:logger/logger.dart';

class LoggerService {
  LoggerService._();

  static final Logger logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      printTime: true,
    ),
  );

  static void info(dynamic message) {
    logger.i(message);
  }

  static void error(dynamic message) {
    logger.e(message);
  }

  static void warning(dynamic message) {
    logger.w(message);
  }

  static void debug(dynamic message) {
    logger.d(message);
  }
}