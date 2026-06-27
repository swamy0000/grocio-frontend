import 'package:shared_preferences/shared_preferences.dart';

/// Application initialization
class AppInitializer {
  AppInitializer._();

  static Future<void> initialize() async {
    await _initializeSharedPreferences();

    // Future initializations:
    // Firebase.initializeApp();
    // Hive.initFlutter();
    // Notifications.initialize();
  }

  static Future<void> _initializeSharedPreferences() async {
    await SharedPreferences.getInstance();
  }

  static Future<void> cleanup() async {
    // Reserved for future cleanup.
  }
}