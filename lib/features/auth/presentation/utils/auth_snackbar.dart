import 'package:flutter/material.dart';
import 'package:grocio/core/theme/app_colors.dart';

class AuthSnackbar {
  AuthSnackbar._();

  static void success(
    BuildContext context,
    String message,
  ) {
    _show(
      context,
      message,
      AppColors.success
    );
  }

  static void error(
    BuildContext context,
    String message,
  ) {
    _show(
      context,
      message,
      AppColors.error
    );
  }

  static void info(
    BuildContext context,
    String message,
  ) {
    _show(
      context,
      message,
      Colors.black87,
    );
  }

  static void _show(
    BuildContext context,
    String message,
    Color color,
  ) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        content: Text(message),
      ),
    );
  }
}