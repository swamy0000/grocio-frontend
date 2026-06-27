import 'package:flutter/material.dart';

class AppShadows {
  AppShadows._();

  static const ultraSoft = [
    BoxShadow(color: Color(0x07000000), blurRadius: 18, offset: Offset(0, 6)),
  ];

  static const soft = [
    BoxShadow(color: Color(0x0A000000), blurRadius: 24, offset: Offset(0, 10)),
  ];

  static const medium = [
    BoxShadow(color: Color(0x12000000), blurRadius: 34, offset: Offset(0, 14)),
  ];

  static const floating = [
    BoxShadow(color: Color(0x18000000), blurRadius: 42, offset: Offset(0, 18)),
  ];
}
