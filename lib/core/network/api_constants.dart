import '../config/app_config.dart';

class ApiConstants {
  ApiConstants._();

  static const String baseUrl = AppConfig.baseUrl;

  // Authentication
  static const checkPhone = "$baseUrl/auth/check-phone";
  static const register = "$baseUrl/auth/register";
  static const login = "$baseUrl/auth/login";
  static const updatePin = "$baseUrl/auth/update-pin";
  // HOME
  static const home = "$baseUrl/home";
  // CART
  static const cartSync = "$baseUrl/cart/sync";

  static const cart = "$baseUrl/cart";

  static const checkout = "$baseUrl/checkout";

  static const cartValidate = "$baseUrl/cart/validate";

  static const paymentModes = "$baseUrl/orders/payment-modes";

  static const verifyPayment = "$baseUrl/payments/verify";

  static const categories = "$baseUrl/categories";
  //----------------------------------------------------------
  // Coupons
  //----------------------------------------------------------

  static const couponValidate = "$baseUrl/coupons/validate";

  static const couponsAvailable = "$baseUrl/coupons/available";

  static const couponsBest = "$baseUrl/coupons/best";

  static const couponDetails = "$baseUrl/coupons/details";

  static const couponSave = "$baseUrl/coupons/cart/save";

  static const couponRemove = "$baseUrl/coupons/cart/remove";

  static const couponActive = "$baseUrl/coupons/cart/active";
}
