import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/widgets/buttons/premium_button.dart';

import '../../../../shared/widgets/inputs/app_pin_field.dart';

import '../providers/auth_provider.dart';
import '../utils/auth_snackbar.dart';
import '../utils/auth_validator.dart';

import '../widgets/common/auth_footer.dart';
import '../widgets/common/auth_header.dart';
import '../widgets/common/auth_layout.dart';

import '../widgets/login/forgot_pin_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.phoneNumber});

  final String phoneNumber;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _pinController = TextEditingController();

  String? _pinError;

  bool get _canLogin => _pinController.text.trim().length == 4;

  @override
  void initState() {
    super.initState();

    _pinController.addListener(() {
      setState(() {
        _pinError = null; // optional
      });
    });
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    FocusScope.of(context).unfocus();

    final error = AuthValidator.validatePin(_pinController.text.trim());

    if (error != null) {
      setState(() {
        _pinError = error;
      });
      return;
    }

    final provider = context.read<AuthProvider>();

    final response = await provider.login(
      phone: widget.phoneNumber,
      pin: _pinController.text.trim(),
    );

    if (!mounted) return;

    if (response == null) {
      _pinController.clear();

      setState(() {
        _pinError = provider.errorMessage ?? "Login failed";
      });

      AuthSnackbar.error(context, provider.errorMessage ?? "Login failed");

      return;
    }

    AuthSnackbar.success(context, "Welcome back ${response.name}");

    context.go(AppRoutes.main);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (_, provider, __) {
        return AuthLayout(
          showBackButton: true,

          header: AuthHeader(
            title: "Welcome Back 👋",
            subtitle: "Enter your secure 4-digit PIN",
            phone: "+91 ${widget.phoneNumber}",
          ),

          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppPinField(
                controller: _pinController,
                enabled: !provider.isLoading,
                errorText: _pinError,
                onCompleted: (_) {},
              ),

              const SizedBox(height: 12),

              ForgotPinButton(phoneNumber: widget.phoneNumber),

              const SizedBox(height: 28),
              PremiumButton(
                text: "Continue",
                loading: provider.isLoading,
                enabled: _canLogin,
                onPressed: _login,
              ),
            ],
          ),

          footer: const AuthFooter(),
        );
      },
    );
  }
}
