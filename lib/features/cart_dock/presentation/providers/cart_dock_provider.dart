import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CartDockProvider extends ChangeNotifier {
  //----------------------------------------------------------
  // Constants
  //----------------------------------------------------------

  static const double margin = 16;
  static const double minTop = 100;
  static const double bottomPadding = 170;

  //----------------------------------------------------------
  // UI State
  //----------------------------------------------------------

  bool _expanded = false;
  bool _bounce = false;
  bool _dragging = false;
  bool _isRightSide = false;

  int _itemCount = 0;
  double _totalAmount = 0;

  Timer? _timer;

  //----------------------------------------------------------
  // Floating Position (Absolute)
  //----------------------------------------------------------

  Offset _position = const Offset(margin, 580);

  Offset get position => _position;

  bool get expanded => _expanded;

  bool get bounce => _bounce;

  bool get dragging => _dragging;

  bool get isRightSide => _isRightSide;

  int get itemCount => _itemCount;

  double get totalAmount => _totalAmount;

  double get opacity => _dragging ? .85 : 1;

  double get scale {
    if (_dragging) return .95;
    if (_bounce) return 1.12;
    return 1;
  }

  //----------------------------------------------------------
  // Cart Updates
  //----------------------------------------------------------

  void updateCart({
    required int itemCount,
    required double totalAmount,
  }) {
    if (_itemCount == itemCount &&
        _totalAmount == totalAmount) {
      return;
    }

    final previous = _itemCount;

    _itemCount = itemCount;
    _totalAmount = totalAmount;

    if (itemCount > previous) {
      _playBounce();
    } else {
      notifyListeners();
    }
  }

  //----------------------------------------------------------
  // Bounce Animation
  //----------------------------------------------------------

  Future<void> _playBounce() async {
    _timer?.cancel();

    HapticFeedback.lightImpact();

    _bounce = true;
    _expanded = true;

    notifyListeners();

    await Future.delayed(
      const Duration(milliseconds: 180),
    );

    _bounce = false;

    notifyListeners();

    _timer = Timer(
      const Duration(milliseconds: 1800),
      () {
        _expanded = false;
        notifyListeners();
      },
    );
  }

  //----------------------------------------------------------
  // Drag
  //----------------------------------------------------------

  void startDragging() {
    _dragging = true;

    _timer?.cancel();

    notifyListeners();
  }

  void updatePosition(
    Offset position,
    Size screen,
  ) {
    final maxX = screen.width - 60;

    final maxY =
        screen.height - bottomPadding;

    _position = Offset(
      position.dx.clamp(
        0.0,
        maxX,
      ),
      position.dy.clamp(
        minTop,
        maxY,
      ),
    );

    notifyListeners();
  }

  void stopDragging(Size screen) {
    _dragging = false;

    snapToNearestEdge(screen);
  }

  //----------------------------------------------------------
  // Snap
  //----------------------------------------------------------

  void snapToNearestEdge(Size screen) {
    final center =
        _position.dx + 30;

    _isRightSide =
        center > screen.width / 2;

    final targetX = _isRightSide
        ? screen.width - 60 - margin
        : margin;

    _position = Offset(
      targetX,
      _position.dy,
    );

    HapticFeedback.selectionClick();

    notifyListeners();
  }

  //----------------------------------------------------------
  // Optional Scroll Effect
  //----------------------------------------------------------

  void onScrollStart() {
    if (_dragging) return;

    notifyListeners();
  }

  void onScrollEnd() {
    if (_dragging) return;

    notifyListeners();
  }

  //----------------------------------------------------------
  // Dispose
  //----------------------------------------------------------

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}