class ApiEndpoints {
  ApiEndpoints._();

  // Base URL - Configure in environment
  static const String baseUrl = 'https://api.example.com/v1';

  // Authentication Endpoints
  static const String auth = '/auth';
  static const String login = '$auth/login';
  static const String signup = '$auth/signup';
  static const String refreshToken = '$auth/refresh';
  static const String logout = '$auth/logout';
  static const String verifyEmail = '$auth/verify-email';
  static const String forgotPassword = '$auth/forgot-password';
  static const String resetPassword = '$auth/reset-password';

  // Categories Endpoints
  static const String categories = '/categories';
  static String categoryById(String categoryId) => '$categories/$categoryId';
  static String categoryProducts(String categoryId) =>
      '/products/category/$categoryId';
  static String categorySubcategories(String categoryId) =>
      '$categories/$categoryId/subcategories';

  // Products Endpoints
  static const String products = '/products';
  static String productsBySubcategory(String subcategoryId) =>
      '$products?subcategory=$subcategoryId';
  static String productById(String productId) => '$products/$productId';
  static String productSearch = '$products/search';

  // Cart Endpoints
  static const String cart = '/cart';
  static const String cartItems = '$cart/items';
  static String cartItem(String itemId) => '$cartItems/$itemId';
  static const String cartCheckout = '$cart/checkout';

  //----------------------------------------------------------
  // Orders
  //----------------------------------------------------------

  static const String orders = "/orders";

  /// User Orders
  static String userOrders(int userId) => "$orders/user/$userId";

  /// Order Details
  static String orderDetails(int orderId) => "$orders/$orderId/details";

  /// Orders By Status
  static String ordersByStatus(int userId,String status) => "$orders/user/$userId/status/$status";

  /// Cancel Order
  static String cancelOrder(String orderId) => "$orders/$orderId/cancel";

  /// Track Order
  static String orderTracking(String orderId) => "$orders/$orderId/tracking";

  // Payment Endpoints
  static const String payments = '/payments';
  static const String createPayment = '$payments/create';
  static const String verifyPayment = '$payments/verify';

  // Notifications Endpoints
  static const String notifications = '/notifications';
  static String markAsRead(String notificationId) =>
      '$notifications/$notificationId/read';

  // Search Endpoints
  static const String search = '/search';

  // Reviews & Ratings Endpoints
  static const String reviews = '/reviews';
  static String createReview(String productId) =>
      '$products/$productId/reviews';

  //----------------------------------------------------------
  // Profile
  //----------------------------------------------------------
  static const String users = '/users';
  static String updateUserProfile(String userId) => "/users/update/$userId";
  static String updateProfile(String userId) => '$users/$userId';
  static String deleteUser(String userId) => '$users/$userId';
  static String userProfile(String userId) => '$users/$userId';

  //Address Endpoints

  static String userAddresses(String userId) => "/addresses/user/$userId";

  static const String addAddress = "/addresses/add";

  static String updateAddress(String   addressId) => "/addresses/update/$addressId";

  static String deleteAddress(String addressId) => "/addresses/delete/$addressId";

  static String setDefaultAddress(String userId, String addressId) =>
      "/addresses/$userId/set-default/$addressId";
}
