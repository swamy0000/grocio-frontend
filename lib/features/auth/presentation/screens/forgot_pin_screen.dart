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

class ForgotPinScreen extends StatefulWidget {
  const ForgotPinScreen({
    super.key,
    required this.phoneNumber,
  });

  final String phoneNumber;

  @override
  State<ForgotPinScreen> createState() => _ForgotPinScreenState();
}

class _ForgotPinScreenState extends State<ForgotPinScreen> {
  final _pinController = TextEditingController();
  final _confirmController = TextEditingController();

  String? pinError;
  String? confirmError;

  bool get canContinue =>
      _pinController.text.length == 4 &&
      _confirmController.text.length == 4 &&
      _pinController.text == _confirmController.text;

  @override
  void dispose() {
    _pinController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _validatePins() {
    setState(() {
      pinError = null;

      if (_confirmController.text.isEmpty) {
        confirmError = null;
        return;
      }

      if (_confirmController.text.length < 4) {
        confirmError = null;
        return;
      }

      if (_pinController.text != _confirmController.text) {
        confirmError = "PINs do not match";
      } else {
        confirmError = null;
      }
    });
  }

  Future<void> updatePin() async {
    FocusScope.of(context).unfocus();

    setState(() {
      pinError = AuthValidator.validatePin(
        _pinController.text,
      );

      confirmError = AuthValidator.validateConfirmPin(
        _pinController.text,
        _confirmController.text,
      );
    });

    if (pinError != null || confirmError != null) {
      return;
    }

    final provider = context.read<AuthProvider>();

    final response = await provider.updatePin(
      phone: widget.phoneNumber,
      pin: _pinController.text.trim(),
    );

    if (!mounted) return;

    if (response == null) {
      AuthSnackbar.error(
        context,
        provider.errorMessage ?? "Unable to update PIN",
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
            title: "Reset PIN",
            subtitle: "Create a new secure PIN",
            phone: "+91 ${widget.phoneNumber}",
          ),

          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                enabled: !provider.isLoading,
                errorText: pinError,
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
                controller: _confirmController,
                enabled: !provider.isLoading,
                errorText: confirmError,
                onChanged: (_) => _validatePins(),
                onCompleted: (_) => _validatePins(),
              ),

              const SizedBox(height: 32),

              PremiumButton(
                text: "Update PIN",
                loading: provider.isLoading,
                onPressed: canContinue ? updatePin : null,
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