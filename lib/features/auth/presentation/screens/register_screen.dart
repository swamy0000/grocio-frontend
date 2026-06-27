import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/widgets/buttons/premium_button.dart';
import '../../../../shared/widgets/inputs/app_pin_field.dart';
import '../../../../shared/widgets/inputs/app_text_field.dart';
import '../providers/auth_provider.dart';
import '../utils/auth_snackbar.dart';
import '../utils/auth_validator.dart';
import '../widgets/common/auth_footer.dart';
import '../widgets/common/auth_header.dart';
import '../widgets/common/auth_layout.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
    required this.phoneNumber,
  });

  final String phoneNumber;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _pinController = TextEditingController();
  final _confirmPinController = TextEditingController();

  String? nameError;
  String? emailError;
  String? pinError;
  String? confirmPinError;

  bool get canContinue =>
      _nameController.text.trim().isNotEmpty &&
      _pinController.text.length == 4 &&
      _confirmPinController.text.length == 4 &&
      _pinController.text == _confirmPinController.text;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _pinController.dispose();
    _confirmPinController.dispose();
    super.dispose();
  }

  void _validatePins() {
    setState(() {
      pinError = null;

      if (_confirmPinController.text.isEmpty) {
        confirmPinError = null;
        return;
      }

      if (_confirmPinController.text.length < 4) {
        confirmPinError = null;
        return;
      }

      if (_pinController.text != _confirmPinController.text) {
        confirmPinError = "PINs do not match";
      } else {
        confirmPinError = null;
      }
    });
  }

  Future<void> register() async {
    FocusScope.of(context).unfocus();

    setState(() {
      nameError = AuthValidator.validateName(
        _nameController.text,
      );

      emailError = AuthValidator.validateEmail(
        _emailController.text,
      );

      pinError = AuthValidator.validatePin(
        _pinController.text,
      );

      confirmPinError = AuthValidator.validateConfirmPin(
        _pinController.text,
        _confirmPinController.text,
      );
    });

    if (nameError != null ||
        emailError != null ||
        pinError != null ||
        confirmPinError != null) {
      return;
    }

    final provider = context.read<AuthProvider>();

    final response = await provider.register(
      name: _nameController.text.trim(),
      phone: widget.phoneNumber,
      pin: _pinController.text,
      email: _emailController.text.trim().isEmpty
          ? null
          : _emailController.text.trim(),
    );

    if (!mounted) return;

    if (response == null) {
      AuthSnackbar.error(
        context,
        provider.errorMessage ?? "Registration failed",
      );
      return;
    }

    AuthSnackbar.success(
      context,
      response.message,
    );

    context.go(
      AppRoutes.login,
      extra: widget.phoneNumber,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (_, provider, __) {
        return AuthLayout(
          showBackButton: true,

          header: AuthHeader(
            title: "Create Account",
            subtitle: "Complete your profile to continue",
            phone: "+91 ${widget.phoneNumber}",
          ),

          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                controller: _nameController,
                label: "Full Name",
                hint: "John Doe",
                errorText: nameError,
                onChanged: (_) {
                  setState(() {
                    nameError = null;
                  });
                },
              ),

              const SizedBox(height: 20),

              AppTextField(
                controller: _emailController,
                label: "Email (Optional)",
                hint: "john@email.com",
                keyboardType: TextInputType.emailAddress,
                errorText: emailError,
                onChanged: (_) {
                  setState(() {
                    emailError = null;
                  });
                },
              ),

              const SizedBox(height: 24),

              const Text(
                "Create PIN",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              AppPinField(
                controller: _pinController,
                errorText: pinError,
                enabled: !provider.isLoading,
                onChanged: (_) => _validatePins(),
                onCompleted: (_) => _validatePins(),
              ),

              const SizedBox(height: 24),

              const Text(
                "Confirm PIN",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              AppPinField(
                controller: _confirmPinController,
                errorText: confirmPinError,
                enabled: !provider.isLoading,
                onChanged: (_) => _validatePins(),
                onCompleted: (_) => _validatePins(),
              ),

              const SizedBox(height: 32),

              PremiumButton(
                text: "Create Account",
                loading: provider.isLoading,
                onPressed: canContinue ? register : null,
              ),

              const SizedBox(height: 24),
            ],
          ),

          footer: const AuthFooter(),
        );
      },
    );
  }
}