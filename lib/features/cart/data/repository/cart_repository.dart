import 'package:grocio/features/checkout/data/models/payment_method_model.dart';
import 'package:grocio/features/checkout/data/models/payment_verification_request.dart';
import 'package:grocio/features/checkout/data/models/payment_verification_response.dart';

import '../models/cart_item_response.dart';
import '../models/cart_sync_request.dart';
import '../models/cart_validation_response.dart';
import '../models/checkout_request.dart';
import '../models/checkout_response.dart';

import '../services/cart_service.dart';

class CartRepository {
  CartRepository({CartService? service}) : _service = service ?? CartService();

  final CartService _service;

  //----------------------------------------------------------
  // Sync Cart
  //----------------------------------------------------------

  Future<List<CartItemResponse>> syncCart({
    required int userId,
    required List<CartSyncRequest> items,
  }) {
    return _service.syncCart(userId: userId, items: items);
  }

  //----------------------------------------------------------
  // Get Cart
  //----------------------------------------------------------

  Future<List<CartItemResponse>> getCart({required int userId}) {
    return _service.getCart(userId: userId);
  }

  //----------------------------------------------------------
  // Validate Cart
  //----------------------------------------------------------

  Future<CartValidationResponse> validateCart({required int userId}) async {
    final response = await _service.validateCart(userId: userId);

    return CartValidationResponse.fromJson(response);
  }

  //----------------------------------------------------------
  // Checkout
  //----------------------------------------------------------

  Future<CheckoutResponse> checkout({required CheckoutRequest request}) async {
    final response = await _service.checkout(request: request.toJson());

    return CheckoutResponse.fromJson(response);
  }

  //---------------------------------------------------------
  // Payment Methods
  //---------------------------------------------------------

  Future<List<PaymentMethodModel>> getPaymentMethods() {
    return _service.getPaymentMethods();
  }

  //---------------------------------------------------------
  // Verify Payment
  //---------------------------------------------------------

  Future<PaymentVerificationResponse> verifyPayment({
    required String paymentReference,
    required String razorpayOrderId,
    required String razorpayPaymentId,
    required String razorpaySignature,
  }) async {
    final response = await _service.verifyPayment(
      request: PaymentVerificationRequest(
        paymentReference: paymentReference,
        razorpayOrderId: razorpayOrderId,
        razorpayPaymentId: razorpayPaymentId,
        razorpaySignature: razorpaySignature,
      ),
    );

    return PaymentVerificationResponse.fromJson(response);
  }
}
