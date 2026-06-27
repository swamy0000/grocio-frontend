import 'package:flutter/material.dart';

class AppMotion {
  AppMotion._();

  static const standard =
      Curves.easeOutCubic;

  static const emphasized =
      Curves.easeInOutCubic;

  static const decelerate =
      Curves.easeOutQuart;

  static const accelerate =
      Curves.easeInQuart;
}