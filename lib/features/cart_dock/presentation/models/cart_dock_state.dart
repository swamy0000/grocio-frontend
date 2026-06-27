import 'package:flutter/material.dart';

enum CartDockStatus {
  hidden,
  collapsed,
  expanded,
}

class CartDockState {
  final CartDockStatus status;

  final int itemCount;

  final double totalAmount;

  final bool bounce;

  const CartDockState({
    this.status = CartDockStatus.hidden,
    this.itemCount = 0,
    this.totalAmount = 0,
    this.bounce = false,
  });

  bool get isHidden => status == CartDockStatus.hidden;

  bool get isExpanded => status == CartDockStatus.expanded;

  bool get isCollapsed => status == CartDockStatus.collapsed;

  CartDockState copyWith({
    CartDockStatus? status,
    int? itemCount,
    double? totalAmount,
    bool? bounce,
  }) {
    return CartDockState(
      status: status ?? this.status,
      itemCount: itemCount ?? this.itemCount,
      totalAmount: totalAmount ?? this.totalAmount,
      bounce: bounce ?? this.bounce,
    );
  }
}