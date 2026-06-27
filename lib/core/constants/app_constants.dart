class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Grocio';
  static const String appVersion = '1.0.0';
  static const splashDuration = Duration(seconds: 2);

  // API Configuration
  static const String apiBaseUrl = 'https://api.grocio.com/v1';
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration pageTimeout = Duration(seconds: 60);

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Cache Duration
  static const Duration cacheDuration = Duration(hours: 1);
  static const Duration userDataCacheDuration = Duration(minutes: 15);
  static const Duration productListCacheDuration = Duration(hours: 6);

  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
  static const int minPhoneLength = 10;
  static const int maxPhoneLength = 15;

  // UI Constants
  static const double defaultBorderWidth = 1.0;
  static const double errorBorderWidth = 2.0;

  // Animation Durations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);

  // Retry Configuration
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 2);

  // Local Storage Keys
  static const String userPreferencesKey = 'user_preferences';
  static const String cartKey = 'cart_items';
  static const String recentSearchKey = 'recent_searches';
  static const String addressBookKey = 'saved_addresses';

  // Limits
  static const int maxCartItems = 999;
  static const int maxRecentSearches = 10;
  static const int maxSavedAddresses = 5;

  // Error Messages
  static const String genericErrorMessage =
      'Something went wrong. Please try again.';
  static const String networkErrorMessage =
      'Network connection failed. Please check your internet connection.';
  static const String serverErrorMessage =
      'Server error. Please try again later.';
  static const String validationErrorMessage = 'Please check your input.';
  static const String authenticationErrorMessage =
      'Authentication failed. Please login again.';
  static const String authorizationErrorMessage =
      'You do not have permission to perform this action.';
  static const String notFoundErrorMessage = 'Resource not found.';

  // Success Messages
  static const String logoutSuccessMessage = 'Logged out successfully.';
  static const String profileUpdateSuccessMessage =
      'Profile updated successfully.';
  static const String addressAddedSuccessMessage =
      'Address added successfully.';
  static const String addressDeletedSuccessMessage =
      'Address deleted successfully.';
  static const String orderPlacedSuccessMessage = 'Order placed successfully.';

  // Feature Flags
  static const bool enableAnalytics = true;
  static const bool enableCrashReporting = true;
  static const bool enableOfflineMode = false;
}
