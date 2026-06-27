import 'package:flutter/material.dart';
import 'package:grocio/features/auth/data/repository/auth_repository.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../shared/models/product_model.dart';
import '../../data/models/cart_item_response.dart';
import '../../data/models/cart_sync_request.dart';
import '../../data/models/cart_validation_response.dart';
import '../../data/models/checkout_request.dart';
import '../../data/models/checkout_response.dart';
import '../../data/repository/cart_repository.dart';

class CartProvider extends ChangeNotifier {
  CartProvider({
    required CartRepository repository,
    required AuthRepository authRepository,
  }) : _repository = repository,
       _authRepository = authRepository;

  final CartRepository _repository;
  final AuthRepository _authRepository;

  //----------------------------------------------------------
  // TODO
  // Replace after Login implementation
  //----------------------------------------------------------

  //----------------------------------------------------------
  // State
  //----------------------------------------------------------

  bool _loading = false;

  bool get isLoading => _loading;

  String? _error;

  String? get errorMessage => _error;

  List<CartItemResponse> _items = [];

  List<CartItemResponse> get items => List.unmodifiable(_items);

  CartValidationResponse? _validation;

  CartValidationResponse? get validation => _validation;

  CheckoutResponse? _checkoutResponse;

  CheckoutResponse? get checkoutResponse => _checkoutResponse;

  //----------------------------------------------------------
  // Computed
  //----------------------------------------------------------

  int get itemCount => _items.fold(0, (sum, item) => sum + item.qtyCount);

  double get totalAmount =>
      _items.fold(0, (sum, item) => sum + (item.price * item.qtyCount));

  //----------------------------------------------------------
  // Load Cart
  //----------------------------------------------------------

  Future<int> _getUserId() async {
    final userId = await _authRepository.getUserId();

    if (userId == null) {
      throw Exception("User not logged in.");
    }

    return userId;
  }

  Future<void> loadCart({bool forceRefresh = false}) async {
    if (!forceRefresh && _items.isNotEmpty) {
      return;
    }

    try {
      _loading = true;
      _error = null;
      notifyListeners();

      final userId = await _getUserId();
      _items = await _repository.getCart(userId: userId);
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
  //----------------------------------------------------------
  // Quantity
  //----------------------------------------------------------

  int quantity(ProductModel product) {
    try {
      return _items.firstWhere((e) => e.id == product.id).qtyCount;
    } catch (_) {
      return 0;
    }
  }

  //----------------------------------------------------------
  // Refresh
  //----------------------------------------------------------

  Future<void> refresh() async {
    await loadCart();
  }

  Future<void> add(ProductModel product) async {
    await _syncCartItem(product.id, quantity(product) + 1);
  }

  Future<void> increase(ProductModel product) async {
    await _syncCartItem(product.id, quantity(product) + 1);
  }

  Future<void> decrease(ProductModel product) async {
    final qty = quantity(product);

    if (qty == 0) return;

    await _syncCartItem(product.id, qty - 1);
  }

  Future<void> remove(ProductModel product) async {
    await _syncCartItem(product.id, 0);
  }

  Future<void> increaseById(int productId) async {
    final item = _items.firstWhere((e) => e.id == productId);

    await _syncCartItem(productId, item.qtyCount + 1);
  }

  Future<void> decreaseById(int productId) async {
    final item = _items.firstWhere((e) => e.id == productId);

    if (item.qtyCount == 0) return;

    await _syncCartItem(productId, item.qtyCount - 1);
  }

  Future<void> removeById(int productId) async {
    await _syncCartItem(productId, 0);
  }

  //----------------------------------------------------------
  // Sync Cart
  //----------------------------------------------------------
  Future<void> _syncCartItem(int productId, int updatedQty) async {
    try {
      _loading = true;
      _error = null;
      notifyListeners();

      final payload = <CartSyncRequest>[];
      bool exists = false;

      for (final item in _items) {
        if (item.id == productId) {
          exists = true;

          if (updatedQty > 0) {
            payload.add(CartSyncRequest(id: item.id, qtyCount: updatedQty));
          }
        } else {
          payload.add(CartSyncRequest(id: item.id, qtyCount: item.qtyCount));
        }
      }

      if (!exists && updatedQty > 0) {
        payload.add(CartSyncRequest(id: productId, qtyCount: updatedQty));
      }

      final userId = await _getUserId();

      _items = await _repository.syncCart(userId: userId, items: payload);
    } on ApiException catch (e) {
      _error = e.message;
    } catch (_) {
      _error = "Unable to update cart.";
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  //----------------------------------------------------------
  // Validate Cart
  //----------------------------------------------------------

  Future<bool> validateCart() async {
    try {
      _loading = true;
      _error = null;

      notifyListeners();
      final userId = await _getUserId();
      _validation = await _repository.validateCart(userId: userId);

      return _validation!.canProceed;
    } on ApiException catch (e) {
      _error = e.message;
      return false;
    } catch (_) {
      _error = "Unable to validate cart.";
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  //----------------------------------------------------------
  // Checkout
  //----------------------------------------------------------

  Future<bool> checkout({
    required int addressId,
    required String paymentMethod,
  }) async {
    try {
      _loading = true;
      _error = null;

      notifyListeners();
      final userId = await _getUserId();
      final request = CheckoutRequest(
        userId: userId,
        addressId: addressId,
        paymentMethod: paymentMethod,
      );

      _checkoutResponse = await _repository.checkout(request: request);

      return true;
    } on ApiException catch (e) {
      _error = e.message;
      return false;
    } catch (_) {
      _error = "Checkout failed.";
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  //----------------------------------------------------------
  // Clear
  //----------------------------------------------------------

  void clear() {
    _items.clear();
    _validation = null;
    _checkoutResponse = null;
    _error = null;

    notifyListeners();
  }
}
