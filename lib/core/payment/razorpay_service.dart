import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

import 'payment_options.dart';
import 'payment_result.dart';

class RazorpayService {
  RazorpayService() {
    _razorpay = Razorpay();

    _razorpay.on(
      Razorpay.EVENT_PAYMENT_SUCCESS,
      _handleSuccess,
    );

    _razorpay.on(
      Razorpay.EVENT_PAYMENT_ERROR,
      _handleFailure,
    );

    _razorpay.on(
      Razorpay.EVENT_EXTERNAL_WALLET,
      _handleExternalWallet,
    );
  }

  late final Razorpay _razorpay;

  Completer<PaymentResult>? _completer;

  //----------------------------------------------------------
  // Open Razorpay Checkout
  //----------------------------------------------------------

  Future<PaymentResult> open(
    PaymentOptions paymentOptions,
  ) async {
    if (_completer != null &&
        !_completer!.isCompleted) {
      throw Exception(
        "Another payment is already in progress.",
      );
    }

    _completer = Completer<PaymentResult>();

    final options = {
      //------------------------------------------------------
      // Razorpay Credentials
      //------------------------------------------------------

      "key": paymentOptions.key,

      //------------------------------------------------------
      // Backend Razorpay Order Id
      //------------------------------------------------------

      "order_id": paymentOptions.orderId,

      //------------------------------------------------------
      // Amount in Paise
      //------------------------------------------------------

      "amount":
          (paymentOptions.amount * 100).round(),

      "currency": paymentOptions.currency,

      //------------------------------------------------------
      // Merchant
      //------------------------------------------------------

      "name": "Grocio",

      "description":
          paymentOptions.description,

      //------------------------------------------------------
      // Customer
      //------------------------------------------------------

      "prefill": {
        "contact":
            paymentOptions.customerContact,
        "email":
            paymentOptions.customerEmail ??
                "",
      },

      //------------------------------------------------------
      // Theme
      //------------------------------------------------------

      "theme": {
        "color": "#111111",
      },

      //------------------------------------------------------
      // Retry
      //------------------------------------------------------

      "retry": {
        "enabled": true,
        "max_count": 2,
      },

      //------------------------------------------------------
      // UPI
      //------------------------------------------------------

      "send_sms_hash": true,

      //------------------------------------------------------
      // Modal Behaviour
      //------------------------------------------------------

      "modal": {
        "confirm_close": true,
      },
    };

    try {
      _razorpay.open(options);
    } catch (e, stack) {
      debugPrint(e.toString());
      debugPrint(stack.toString());

      return const PaymentResult(
        status: PaymentStatus.failed,
        errorMessage:
            "Unable to launch Razorpay.",
      );
    }

    return _completer!.future;
  }

  //----------------------------------------------------------
  // Payment Success
  //----------------------------------------------------------

  void _handleSuccess(
    PaymentSuccessResponse response,
  ) {
    if (_completer == null ||
        _completer!.isCompleted) {
      return;
    }

    _completer!.complete(
      PaymentResult(
        status: PaymentStatus.success,
        paymentId: response.paymentId,
        orderId: response.orderId,
        signature: response.signature,
      ),
    );
  }

  //----------------------------------------------------------
  // Payment Failed
  //----------------------------------------------------------

  void _handleFailure(
    PaymentFailureResponse response,
  ) {
    if (_completer == null ||
        _completer!.isCompleted) {
      return;
    }

    _completer!.complete(
      PaymentResult(
        status: PaymentStatus.failed,
        errorCode: response.code,
        errorMessage:
            response.message ??
                "Payment failed.",
      ),
    );
  }

  //----------------------------------------------------------
  // External Wallet
  //----------------------------------------------------------

  void _handleExternalWallet(
    ExternalWalletResponse response,
  ) {
    if (_completer == null ||
        _completer!.isCompleted) {
      return;
    }

    _completer!.complete(
      PaymentResult(
        status: PaymentStatus.cancelled,
        walletName: response.walletName,
      ),
    );
  }

  //----------------------------------------------------------
  // Dispose
  //----------------------------------------------------------

  void dispose() {
    _razorpay.clear();
  }
}