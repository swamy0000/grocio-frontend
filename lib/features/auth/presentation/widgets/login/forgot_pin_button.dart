import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:grocio/app/app_routes.dart';

class ForgotPinButton extends StatelessWidget {
  const ForgotPinButton({
    super.key,
    required this.phoneNumber,
  });

  final String phoneNumber;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        context.push(
          AppRoutes.forgotPin,
          extra: phoneNumber,
        );
      },
      child: const Text("Forgot PIN?"),
    );
  }
}