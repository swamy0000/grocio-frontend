import 'package:flutter/material.dart';

import '../../../../core/constants/payment_constants.dart';
import '../../../../core/payment/checkout_flow_result.dart';
import '../../../../core/payment/payment_options.dart';
import '../../../../core/payment/payment_result.dart';
import '../../../../core/payment/razorpay_service.dart';

import '../../../auth/data/repository/auth_repository.dart';

import '../../../cart/data/models/checkout_request.dart';
import '../../../cart/data/models/checkout_response.dart';
import '../../../cart/data/repository/cart_repository.dart';

import '../../data/models/payment_method_model.dart';
import '../../data/models/payment_verification_response.dart';

class CheckoutProvider extends ChangeNotifier {
  CheckoutProvider({
    required CartRepository repository,
    required AuthRepository authRepository,
    required RazorpayService razorpayService,
  })  : _repository = repository,
        _authRepository = authRepository,
        _razorpayService = razorpayService;

  final CartRepository _repository;

  final AuthRepository _authRepository;

  final RazorpayService _razorpayService;

  //----------------------------------------------------------
  // State
  //----------------------------------------------------------

  bool _loading = false;

  bool get isLoading => _loading;

  String? _error;

  String? get errorMessage => _error;

  final List<PaymentMethodModel> _paymentMethods = [];

  List<PaymentMethodModel> get paymentMethods =>
      List.unmodifiable(_paymentMethods);

  PaymentMethodModel? _selectedMethod;

  PaymentMethodModel? get selectedMethod =>
      _selectedMethod;

  CheckoutResponse? _checkoutResponse;

  CheckoutResponse? get checkoutResponse =>
      _checkoutResponse;

  //----------------------------------------------------------
  // Payment Method
  //----------------------------------------------------------

  Future<void> loadPaymentMethods() async {
    try {
      _loading = true;
      _error = null;

      notifyListeners();

      final methods =
          await _repository.getPaymentMethods();

      _paymentMethods
        ..clear()
        ..addAll(methods);

      if (_paymentMethods.isNotEmpty) {
        _selectedMethod =
            _paymentMethods.firstWhere(
          (e) => e.isAvailable,
          orElse: () => _paymentMethods.first,
        );
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void selectMethod(
    PaymentMethodModel method,
  ) {
    if (!method.isAvailable) return;

    _selectedMethod = method;

    notifyListeners();
  }

  bool isSelected(
    PaymentMethodModel method,
  ) {
    return _selectedMethod?.id ==
        method.id;
  }

  bool get hasMethods =>
      _paymentMethods.isNotEmpty;

  //----------------------------------------------------------
  // Payment
  //----------------------------------------------------------

  Future<CheckoutFlowResult> pay({
    required int addressId,
  }) async {
    if (_selectedMethod == null) {
      return const CheckoutFlowResult(
        status: CheckoutFlowStatus.failed,
        message:
            "Please select a payment method.",
      );
    }

    try {
      _loading = true;
      _error = null;

      notifyListeners();

      //------------------------------------------
      // Checkout API
      //------------------------------------------

      final userId = await _getUserId();

      final checkout =
          await _repository.checkout(
        request: CheckoutRequest(
          userId: userId,
          addressId: addressId,
          paymentMethod:
              _selectedMethod!.code,
        ),
      );

      _checkoutResponse = checkout;

      //------------------------------------------
      // COD
      //------------------------------------------

      if (checkout.paymentGateway ==
          PaymentConstants.none) {
        return const CheckoutFlowResult(
          status:
              CheckoutFlowStatus.success,
        );
      }

      //------------------------------------------
      // Razorpay
      //------------------------------------------

      final payment =
          await _razorpayService.open(
        PaymentOptions(
          key: checkout.razorpayKeyId!,
          orderId:
              checkout.gatewayOrderId!,
          amount:
              checkout.payableAmount,
          currency:
              checkout.currency,
          customerName:
              await _customerName(),
          customerContact:
              await _customerPhone(),
          customerEmail:
              await _customerEmail(),
        ),
      );

      //------------------------------------------
      // Cancelled
      //------------------------------------------

      if (payment.isCancelled) {
        return const CheckoutFlowResult(
          status:
              CheckoutFlowStatus.cancelled,
          message:
              "Payment cancelled.",
        );
      }

      //------------------------------------------
      // Failed
      //------------------------------------------

      if (payment.isFailed) {
        return CheckoutFlowResult(
          status:
              CheckoutFlowStatus.failed,
          message:
              payment.errorMessage ??
                  "Payment failed.",
        );
      }

      //------------------------------------------
      // Verify
      //------------------------------------------

      final verification =
          await verifyPayment(
        checkout,
        payment,
      );

      if (!verification.verified) {
        return CheckoutFlowResult(
          status:
              CheckoutFlowStatus.failed,
          message:
              verification.message,
        );
      }

      return CheckoutFlowResult(
        status:
            CheckoutFlowStatus.success,
        message:
            verification.message,
      );
    } catch (e) {
      _error = e.toString();

      return CheckoutFlowResult(
        status:
            CheckoutFlowStatus.failed,
        message: _error,
      );
    } finally {
      _loading = false;

      notifyListeners();
    }
  }
    //----------------------------------------------------------
  // Verify Razorpay Payment
  //----------------------------------------------------------

  Future<PaymentVerificationResponse> verifyPayment(
    CheckoutResponse checkout,
    PaymentResult payment,
  ) async {
    return await _repository.verifyPayment(
      paymentReference: checkout.paymentReference,
      razorpayOrderId: payment.orderId!,
      razorpayPaymentId: payment.paymentId!,
      razorpaySignature: payment.signature!,
    );
  }

  //----------------------------------------------------------
  // User
  //----------------------------------------------------------

  Future<int> _getUserId() async {
    final userId = await _authRepository.getUserId();

    if (userId == null) {
      throw Exception("User session expired.");
    }

    return userId;
  }

  //----------------------------------------------------------
  // Customer Details
  //----------------------------------------------------------

  Future<String> _customerName() async {
    try {
      final name =
          await _authRepository.getUserName();

      if (name == null || name.isEmpty) {
        return "Grocio Customer";
      }

      return name;
    } catch (_) {
      return "Grocio Customer";
    }
  }

  Future<String> _customerPhone() async {
    try {
      final phone =
          await _authRepository.getPhoneNumber();

      return phone ?? "";
    } catch (_) {
      return "";
    }
  }

  Future<String?> _customerEmail() async {
    try {
      return await _authRepository.getEmail();
    } catch (_) {
      return null;
    }
  }

  //----------------------------------------------------------
  // Helpers
  //----------------------------------------------------------

  String? get selectedPaymentCode =>
      _selectedMethod?.code;

  String? get selectedPaymentName =>
      _selectedMethod?.name;

  bool get hasSelectedMethod =>
      _selectedMethod != null;

  void clear() {
    _error = null;
    _checkoutResponse = null;
    _selectedMethod = null;
    _paymentMethods.clear();

    notifyListeners();
  }
}